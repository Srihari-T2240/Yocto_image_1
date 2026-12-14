/*# ==============================================================================
# Copyright (c) 2025 Tessolve Semiconductors Pvt Ltd.
# All rights reserved.
#
# File Name   : pwm.c
# Description : PWM device driver for LicheeRV Nano platform
#
# Enhancements:
#   1. Safe duty / period clamping to avoid invalid user inputs
#   2. PWM output disable during suspend for power optimization
#
# Authors:
#   1. Sivakumar Kumarasamy <sivakumar.kumarsamy@tessolve.com>
#   2. Hemappriya Venkatraju <hemappriya.venkatraju@tessolve.com>
#
# ==============================================================================*/

#include <linux/clk.h>
#include <linux/err.h>
#include <linux/io.h>
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/of.h>
#include <linux/platform_device.h>
#include <linux/pwm.h>
#include <linux/delay.h>
#include <linux/slab.h>
#include <linux/version.h>

/* Register offsets */
#define REG_HLPERIOD        0x0
#define REG_PERIOD          0x4
#define REG_GROUP           0x8
#define REG_FREQNUM         0x20
#define REG_FREQDATA        0x24
#define REG_POLARITY        0x40
#define REG_PWMSTART        0x44
#define REG_PWMUPDATE       0x4C
#define REG_FREQEN          0x9C
#define REG_FREQ_DONE_NUM   0xC0
#define REG_PWM_OE          0xD0

#define PWM_REG_NUM         0x80

struct cv_pwm_channel {
    u32 period;
    u32 hlperiod;
};

struct cv_pwm_chip {
    struct pwm_chip chip;
    void __iomem *base;
    struct clk *base_clk;
    u8 polarity_mask;
    bool no_polarity;
    u32 pwm_saved_regs[PWM_REG_NUM];
};

static inline struct cv_pwm_chip *
to_cv_pwm_chip(struct pwm_chip *chip)
{
    return container_of(chip, struct cv_pwm_chip, chip);
}

/* ---------------------------------------------------- */
/* PWM REQUEST / FREE                                   */
/* ---------------------------------------------------- */

static int pwm_cv_request(struct pwm_chip *chip,
                          struct pwm_device *pwm_dev)
{
    struct cv_pwm_channel *channel;

    channel = kzalloc(sizeof(*channel), GFP_KERNEL);
    if (!channel)
        return -ENOMEM;

    return pwm_set_chip_data(pwm_dev, channel);
}

static void pwm_cv_free(struct pwm_chip *chip,
                        struct pwm_device *pwm_dev)
{
    struct cv_pwm_channel *channel = pwm_get_chip_data(pwm_dev);

    pwm_set_chip_data(pwm_dev, NULL);
    kfree(channel);
}

/* ---------------------------------------------------- */
/* SAFE DUTY / PERIOD CLAMPING                          */
/* ---------------------------------------------------- */

static int pwm_cv_config(struct pwm_chip *chip,
                         struct pwm_device *pwm_dev,
                         int duty_ns, int period_ns)
{
    struct cv_pwm_chip *our_chip = to_cv_pwm_chip(chip);
    struct cv_pwm_channel *channel = pwm_get_chip_data(pwm_dev);
    u64 cycles;

    /* Defensive checks */
    if (period_ns <= 0)
        return -EINVAL;

    if (duty_ns < 0)
        duty_ns = 0;

    if (duty_ns > period_ns)
        duty_ns = period_ns;

    cycles = clk_get_rate(our_chip->base_clk);
    cycles *= period_ns;
    do_div(cycles, NSEC_PER_SEC);

    /* Minimum safe cycles */
    if (cycles < 2)
        cycles = 2;

    channel->period = cycles;

    cycles = cycles * duty_ns;
    do_div(cycles, period_ns);

    /* Avoid 0% and 100% lock */
    if (cycles == 0)
        cycles = 1;

    if (cycles >= channel->period)
        cycles = channel->period - 1;

    channel->hlperiod = channel->period - cycles;

    return 0;
}

/* ---------------------------------------------------- */
/* ENABLE / DISABLE                                     */
/* ---------------------------------------------------- */

static int pwm_cv_enable(struct pwm_chip *chip,
                          struct pwm_device *pwm_dev)
{
    struct cv_pwm_chip *our_chip = to_cv_pwm_chip(chip);
    struct cv_pwm_channel *channel = pwm_get_chip_data(pwm_dev);
    u32 value;

    writel(channel->period,
           our_chip->base + REG_GROUP * pwm_dev->hwpwm + REG_PERIOD);

    writel(channel->hlperiod,
           our_chip->base + REG_GROUP * pwm_dev->hwpwm + REG_HLPERIOD);

    value = readl(our_chip->base + REG_PWMSTART);
    value |= (1 << pwm_dev->hwpwm);

    writel(value, our_chip->base + REG_PWM_OE);
    writel(value, our_chip->base + REG_PWMSTART);

    return 0;
}

static void pwm_cv_disable(struct pwm_chip *chip,
                            struct pwm_device *pwm_dev)
{
    struct cv_pwm_chip *our_chip = to_cv_pwm_chip(chip);
    u32 value;

    value = readl(our_chip->base + REG_PWMSTART);
    value &= ~(1 << pwm_dev->hwpwm);

    writel(value, our_chip->base + REG_PWM_OE);
    writel(value, our_chip->base + REG_PWMSTART);
}

/* ---------------------------------------------------- */
/* APPLY                                                */
/* ---------------------------------------------------- */

static int pwm_cv_apply(struct pwm_chip *chip,
                        struct pwm_device *pwm,
                        const struct pwm_state *state)
{
    int ret;

    ret = pwm_cv_config(chip, pwm,
                        state->duty_cycle,
                        state->period);
    if (ret)
        return ret;

    if (state->enabled)
        return pwm_cv_enable(chip, pwm);

    pwm_cv_disable(chip, pwm);
    return 0;
}

/* ---------------------------------------------------- */
/* POWER MANAGEMENT                                     */
/* ---------------------------------------------------- */

#ifdef CONFIG_PM_SLEEP
static int pwm_cv_suspend(struct device *dev)
{
    struct cv_pwm_chip *chip = dev_get_drvdata(dev);

    memcpy_fromio(chip->pwm_saved_regs,
                  chip->base,
                  PWM_REG_NUM * 4);

    /* Disable all PWM outputs to save power */
    writel(0x0, chip->base + REG_PWMSTART);
    writel(0x0, chip->base + REG_PWM_OE);

    return 0;
}

static int pwm_cv_resume(struct device *dev)
{
    struct cv_pwm_chip *chip = dev_get_drvdata(dev);

    memcpy_toio(chip->base,
                chip->pwm_saved_regs,
                PWM_REG_NUM * 4);

    return 0;
}
#endif

static SIMPLE_DEV_PM_OPS(pwm_cv_pm_ops,
                         pwm_cv_suspend,
                         pwm_cv_resume);

/* ---------------------------------------------------- */
/* DRIVER SETUP                                         */
/* ---------------------------------------------------- */

static const struct pwm_ops pwm_cv_ops = {
    .request = pwm_cv_request,
    .free    = pwm_cv_free,
    .enable  = pwm_cv_enable,
    .disable = pwm_cv_disable,
    .apply   = pwm_cv_apply,
    .owner   = THIS_MODULE,
};

static const struct of_device_id cv_pwm_match[] = {
    { .compatible = "cvitek,cvi-pwm" },
    { }
};
MODULE_DEVICE_TABLE(of, cv_pwm_match);

static int pwm_cv_probe(struct platform_device *pdev)
{
    struct cv_pwm_chip *chip;
    struct resource *res;
    int ret;

    chip = devm_kzalloc(&pdev->dev, sizeof(*chip), GFP_KERNEL);
    if (!chip)
        return -ENOMEM;

    chip->chip.dev = &pdev->dev;
    chip->chip.ops = &pwm_cv_ops;
    chip->chip.npwm = 4;
    chip->chip.base = -1;

    res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
    chip->base = devm_ioremap_resource(&pdev->dev, res);
    if (IS_ERR(chip->base))
        return PTR_ERR(chip->base);

    chip->base_clk = devm_clk_get(&pdev->dev, NULL);
    if (IS_ERR(chip->base_clk))
        return PTR_ERR(chip->base_clk);

    ret = clk_prepare_enable(chip->base_clk);
    if (ret)
        return ret;

    platform_set_drvdata(pdev, chip);
    return pwmchip_add(&chip->chip);
}

static int pwm_cv_remove(struct platform_device *pdev)
{
    struct cv_pwm_chip *chip = platform_get_drvdata(pdev);

    pwmchip_remove(&chip->chip);
    clk_disable_unprepare(chip->base_clk);
    return 0;
}

static struct platform_driver pwm_cv_driver = {
    .driver = {
        .name = "cvtek-pwm",
        .of_match_table = cv_pwm_match,
        .pm = &pwm_cv_pm_ops,
    },
    .probe  = pwm_cv_probe,
    .remove = pwm_cv_remove,
};

module_platform_driver(pwm_cv_driver);

MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("PWM Driver with Safety and Power Optimizations");
