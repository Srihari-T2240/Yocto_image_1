/* ==============================================================================
 * MPU6050 I2C Driver
 * Platform : LicheeRV Nano
 * ==============================================================================*/

#include <linux/module.h>
#include <linux/i2c.h>
#include <linux/kernel.h>
#include <linux/sysfs.h>

/* Registers */
#define MPU6050_WHO_AM_I     0x75
#define MPU6050_PWR_MGMT_1   0x6B

#define MPU6050_ACCEL_XOUT_H 0x3B
#define MPU6050_ACCEL_YOUT_H 0x3D
#define MPU6050_ACCEL_ZOUT_H 0x3F

#define MPU6050_TEMP_OUT_H   0x41

#define MPU6050_GYRO_XOUT_H  0x43
#define MPU6050_GYRO_YOUT_H  0x45
#define MPU6050_GYRO_ZOUT_H  0x47


/* Read 16-bit register */
static int mpu6050_read_word(struct i2c_client *client, u8 reg)
{
    int high, low;

    high = i2c_smbus_read_byte_data(client, reg);
    if (high < 0)
        return high;

    low = i2c_smbus_read_byte_data(client, reg + 1);
    if (low < 0)
        return low;

    return (s16)((high << 8) | low);
}


/* ---------- Accelerometer ---------- */

static ssize_t accel_x_show(struct device *dev,
                            struct device_attribute *attr, char *buf)
{
    struct i2c_client *client = to_i2c_client(dev);
    return scnprintf(buf, PAGE_SIZE, "%d\n",
            mpu6050_read_word(client, MPU6050_ACCEL_XOUT_H));
}

static ssize_t accel_y_show(struct device *dev,
                            struct device_attribute *attr, char *buf)
{
    struct i2c_client *client = to_i2c_client(dev);
    return scnprintf(buf, PAGE_SIZE, "%d\n",
            mpu6050_read_word(client, MPU6050_ACCEL_YOUT_H));
}

static ssize_t accel_z_show(struct device *dev,
                            struct device_attribute *attr, char *buf)
{
    struct i2c_client *client = to_i2c_client(dev);
    return scnprintf(buf, PAGE_SIZE, "%d\n",
            mpu6050_read_word(client, MPU6050_ACCEL_ZOUT_H));
}


/* ---------- Gyroscope ---------- */

static ssize_t gyro_x_show(struct device *dev,
                           struct device_attribute *attr, char *buf)
{
    struct i2c_client *client = to_i2c_client(dev);
    return scnprintf(buf, PAGE_SIZE, "%d\n",
            mpu6050_read_word(client, MPU6050_GYRO_XOUT_H));
}

static ssize_t gyro_y_show(struct device *dev,
                           struct device_attribute *attr, char *buf)
{
    struct i2c_client *client = to_i2c_client(dev);
    return scnprintf(buf, PAGE_SIZE, "%d\n",
            mpu6050_read_word(client, MPU6050_GYRO_YOUT_H));
}

static ssize_t gyro_z_show(struct device *dev,
                           struct device_attribute *attr, char *buf)
{
    struct i2c_client *client = to_i2c_client(dev);
    return scnprintf(buf, PAGE_SIZE, "%d\n",
            mpu6050_read_word(client, MPU6050_GYRO_ZOUT_H));
}


/* ---------- Temperature ---------- */

static ssize_t temp_show(struct device *dev,
                         struct device_attribute *attr, char *buf)
{
    struct i2c_client *client = to_i2c_client(dev);
    return scnprintf(buf, PAGE_SIZE, "%d\n",
            mpu6050_read_word(client, MPU6050_TEMP_OUT_H));
}


/* Sysfs attributes */

static DEVICE_ATTR_RO(accel_x);
static DEVICE_ATTR_RO(accel_y);
static DEVICE_ATTR_RO(accel_z);

static DEVICE_ATTR_RO(gyro_x);
static DEVICE_ATTR_RO(gyro_y);
static DEVICE_ATTR_RO(gyro_z);

static DEVICE_ATTR_RO(temp);


static struct attribute *mpu_attrs[] = {

    &dev_attr_accel_x.attr,
    &dev_attr_accel_y.attr,
    &dev_attr_accel_z.attr,

    &dev_attr_gyro_x.attr,
    &dev_attr_gyro_y.attr,
    &dev_attr_gyro_z.attr,

    &dev_attr_temp.attr,

    NULL,
};

static const struct attribute_group mpu_attr_group = {
    .attrs = mpu_attrs,
};


/* Probe */

static int mpu6050_probe(struct i2c_client *client,
                         const struct i2c_device_id *id)
{
    int ret;

    dev_info(&client->dev, "MPU6050 probe\n");

    ret = i2c_smbus_read_byte_data(client, MPU6050_WHO_AM_I);
    if (ret < 0)
        return ret;

    dev_info(&client->dev, "WHO_AM_I = 0x%x\n", ret);

    if (ret != 0x68)
        dev_warn(&client->dev, "Unexpected device ID\n");

    /* Wake up sensor */
    ret = i2c_smbus_write_byte_data(client, MPU6050_PWR_MGMT_1, 0x00);
    if (ret < 0)
        return ret;

    /* Create sysfs entries */
    ret = sysfs_create_group(&client->dev.kobj, &mpu_attr_group);
    if (ret)
        return ret;

    dev_info(&client->dev, "MPU6050 initialized\n");

    return 0;
}


/* Remove */

static int mpu6050_remove(struct i2c_client *client)
{
    sysfs_remove_group(&client->dev.kobj, &mpu_attr_group);
    return 0;
}


/* Device ID */

static const struct i2c_device_id mpu6050_id[] = {
    { "mpu6050", 0 },
    { }
};
MODULE_DEVICE_TABLE(i2c, mpu6050_id);


/* Device Tree match */

static const struct of_device_id mpu6050_of_match[] = {
    { .compatible = "invensense,mpu6050" },
    { }
};
MODULE_DEVICE_TABLE(of, mpu6050_of_match);


/* Driver */

static struct i2c_driver mpu6050_driver = {
    .driver = {
        .name = "mpu6050",
        .of_match_table = mpu6050_of_match,
    },
    .probe = mpu6050_probe,
    .remove = mpu6050_remove,
    .id_table = mpu6050_id,
};


module_i2c_driver(mpu6050_driver);

MODULE_LICENSE("GPL");
MODULE_AUTHOR("Tessolve Semiconductors");
MODULE_DESCRIPTION("MPU6050 6-axis I2C Driver");