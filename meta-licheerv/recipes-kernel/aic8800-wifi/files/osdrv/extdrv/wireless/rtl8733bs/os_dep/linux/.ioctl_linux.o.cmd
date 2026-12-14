cmd_/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/ioctl_linux.o := riscv64-unknown-linux-gnu-gcc -Wp,-MMD,/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/.ioctl_linux.o.d -nostdinc -isystem /home/sivakumar/Music/LicheeRV-Nano-Build/host-tools/gcc/riscv64-linux-x86_64/bin/../lib/gcc/riscv64-unknown-linux-gnu/10.2.0/include -I./arch/riscv/include -I./arch/riscv/include/generated  -I./include -I./arch/riscv/include/uapi -I./arch/riscv/include/generated/uapi -I./include/uapi -I./include/generated/uapi -include ./include/linux/kconfig.h -include ./include/linux/compiler_types.h -D__KERNEL__ -fmacro-prefix-map=./= -Wall -Wundef -Werror=strict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-common -fshort-wchar -fno-PIE -Werror=implicit-function-declaration -Werror=implicit-int -Werror=return-type -Wno-format-security -std=gnu89 -mabi=lp64 -mno-ldd -march=rv64imac -Wa,-march=rv64imafdcv0p7 -mno-save-restore -DCONFIG_PAGE_OFFSET=0xffffffe000000000 -mcmodel=medany -mstrict-align -fno-delete-null-pointer-checks -Wno-frame-address -Wno-format-truncation -Wno-format-overflow -Wno-address-of-packed-member -Os -fno-allow-store-data-races -Wframe-larger-than=2048 -fstack-protector-strong -Wno-unused-but-set-variable -Wimplicit-fallthrough -Wno-unused-const-variable -fomit-frame-pointer -Wdeclaration-after-statement -Wvla -Wno-pointer-sign -Wno-stringop-truncation -Wno-zero-length-bounds -Wno-array-bounds -Wno-stringop-overflow -Wno-restrict -Wno-maybe-uninitialized -fno-strict-overflow -fno-stack-check -fconserve-stack -Werror=date-time -Werror=incompatible-pointer-types -Werror=designated-init -Wno-packed-not-aligned -O1 -Wno-unused-variable -Wno-date-time -I/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include -I/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/platform -I/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/hal/btc -DCONFIG_AP_MODE -DCONFIG_P2P -DCONFIG_MP_INCLUDED -DCONFIG_POWER_SAVING -DCONFIG_BT_COEXIST -DCONFIG_EFUSE_CONFIG_FILE -DEFUSE_MAP_PATH=\"/system/etc/wifi/wifi_efuse_8733bs.map\" -DWIFIMAC_PATH=\"/data/wifimac.txt\" -DCONFIG_LOAD_PHY_PARA_FROM_FILE -DREALTEK_CONFIG_PATH=\"/lib/firmware/\" -DCONFIG_TXPWR_BY_RATE=1 -DCONFIG_TXPWR_BY_RATE_EN=1 -DCONFIG_TXPWR_LIMIT=1 -DCONFIG_TXPWR_LIMIT_EN=0 -DCONFIG_RTW_ADAPTIVITY_EN=0 -DCONFIG_RTW_ADAPTIVITY_MODE=0 -DCONFIG_IEEE80211W -DCONFIG_LAYER2_ROAMING -DCONFIG_ROAMING_FLAG=0x3 -DHIGH_ACTIVE_HST2DEV=0 -DCONFIG_RTW_SDIO_PM_KEEP_POWER -DCONFIG_BR_EXT '-DCONFIG_BR_EXT_BRNAME="'br0'"' -DCONFIG_RTW_NAPI -DCONFIG_RTW_GRO -DCONFIG_RTW_NETIF_SG -DCONFIG_PROC_DEBUG -DCONFIG_RTW_UP_MAPPING_RULE=0 -DDM_ODM_SUPPORT_TYPE=0x04 -DCONFIG_LITTLE_ENDIAN -DCONFIG_IOCTL_CFG80211 -DRTW_USE_CFG80211_STA_EVENT -I/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/hal/phydm -DCONFIG_RTL8733B -DCONFIG_HALMAC_RS -I/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/core/crypto  -DMODULE -mno-relax  -DKBUILD_BASENAME='"ioctl_linux"' -DKBUILD_MODNAME='"8733bs"' -c -o /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/ioctl_linux.o /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/ioctl_linux.c

source_/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/ioctl_linux.o := /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/ioctl_linux.c

deps_/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/ioctl_linux.o := \
    $(wildcard include/config/80211n/ht.h) \
    $(wildcard include/config/global/ui/pid.h) \
    $(wildcard include/config/rtw/android.h) \
    $(wildcard include/config/ioctl/cfg80211.h) \
    $(wildcard include/config/support/hw/wps/pbc.h) \
    $(wildcard include/config/ioctl/wext.h) \
    $(wildcard include/config/p2p.h) \
    $(wildcard include/config/wfd.h) \
    $(wildcard include/config/80211ac/vht.h) \
    $(wildcard include/config/wapi/support.h) \
    $(wildcard include/config/background/noise/monitor.h) \
    $(wildcard include/config/signal/display/dbm.h) \
    $(wildcard include/config/platform/rockchips.h) \
    $(wildcard include/config/platform/mt53xx.h) \
    $(wildcard include/config/ieee80211w.h) \
    $(wildcard include/config/rtw/multi/ap.h) \
    $(wildcard include/config/wifi/monitor.h) \
    $(wildcard include/config/concurrent/mode.h) \
    $(wildcard include/config/rtw/repeater/son.h) \
    $(wildcard include/config/doscan/in/busytraffic.h) \
    $(wildcard include/config/mp/included.h) \
    $(wildcard include/config/wext/dont/join/byssid.h) \
    $(wildcard include/config/sdio/hci.h) \
    $(wildcard include/config/sdio/indirect/access.h) \
    $(wildcard include/config/rtw/80211k.h) \
    $(wildcard include/config/bt/coexist.h) \
    $(wildcard include/config/iol.h) \
    $(wildcard include/config/rtw/debug.h) \
    $(wildcard include/config/iol/new/generation.h) \
    $(wildcard include/config/usb/hci.h) \
    $(wildcard include/config/ap/mode.h) \
    $(wildcard include/config/support/fifo/dump.h) \
    $(wildcard include/config/gpio/api.h) \
    $(wildcard include/config/rtw/token/based/xmit.h) \
    $(wildcard include/config/rtw/macaddr/acl.h) \
    $(wildcard include/config/debug/rtw/wx/set/priv.h) \
    $(wildcard include/config/android.h) \
    $(wildcard include/config/wowlan.h) \
    $(wildcard include/config/pno/support.h) \
    $(wildcard include/config/wow/keep/alive/pattern.h) \
    $(wildcard include/config/ap/wowlan.h) \
    $(wildcard include/config/lps/1t1r.h) \
    $(wildcard include/config/append/vendor/ie/enable.h) \
    $(wildcard include/config/rtl8822c.h) \
    $(wildcard include/config/lps.h) \
    $(wildcard include/config/ips.h) \
    $(wildcard include/config/rtl8188e.h) \
    $(wildcard include/config/pci/hci.h) \
    $(wildcard include/config/rtl8192e.h) \
    $(wildcard include/config/rtl8723b.h) \
    $(wildcard include/config/rtl8188f.h) \
    $(wildcard include/config/rtl8188gtv.h) \
    $(wildcard include/config/rtl8703b.h) \
    $(wildcard include/config/rtl8723d.h) \
    $(wildcard include/config/bt/efuse/mask.h) \
    $(wildcard include/config/txpwr/pg/with/pwr/idx.h) \
    $(wildcard include/config/rtw/customer/str.h) \
    $(wildcard include/config/rtw/android/gki.h) \
    $(wildcard include/config/tdls.h) \
    $(wildcard include/config/tdls/ch/sw.h) \
    $(wildcard include/config/tdls/ch/sw/v2.h) \
    $(wildcard include/config/find/best/channel.h) \
    $(wildcard include/config/mac/loopback/driver.h) \
    $(wildcard include/config/gspi/hci.h) \
    $(wildcard include/config/rtl8710b.h) \
    $(wildcard include/config/rtl8192f.h) \
    $(wildcard include/config/rtl8733b.h) \
    $(wildcard include/config/big/endian.h) \
    $(wildcard include/config/little/endian.h) \
    $(wildcard include/config/no/phydm.h) \
    $(wildcard include/config/platform/cmap/intfs.h) \
    $(wildcard include/config/keep/alive/pattern.h) \
    $(wildcard include/config/wireless/ext.h) \
    $(wildcard include/config/wext/priv.h) \
    $(wildcard include/config/compat.h) \
  include/linux/kconfig.h \
    $(wildcard include/config/cc/version/text.h) \
    $(wildcard include/config/cpu/big/endian.h) \
    $(wildcard include/config/booger.h) \
    $(wildcard include/config/foo.h) \
  include/linux/compiler_types.h \
    $(wildcard include/config/have/arch/compiler/h.h) \
    $(wildcard include/config/enable/must/check.h) \
    $(wildcard include/config/cc/has/asm/inline.h) \
  include/linux/compiler_attributes.h \
  include/linux/compiler-gcc.h \
    $(wildcard include/config/retpoline.h) \
    $(wildcard include/config/arch/use/builtin/bswap.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/drv_types.h \
    $(wildcard include/config/arp/keep/alive.h) \
    $(wildcard include/config/beamforming.h) \
    $(wildcard include/config/rtw/80211r.h) \
    $(wildcard include/config/rtw/wnm.h) \
    $(wildcard include/config/rtw/mbo.h) \
    $(wildcard include/config/rtw/wds.h) \
    $(wildcard include/config/rtw/mesh.h) \
    $(wildcard include/config/prealloc/rx/skb/buffer.h) \
    $(wildcard include/config/br/ext.h) \
    $(wildcard include/config/mcc/mode.h) \
    $(wildcard include/config/wmmps/sta.h) \
    $(wildcard include/config/tx/early/mode.h) \
    $(wildcard include/config/narrowband/supporting.h) \
    $(wildcard include/config/tx/ac/lifetime.h) \
    $(wildcard include/config/rtw/ap/data/bmc/to/uc.h) \
    $(wildcard include/config/rtw/mesh/data/bmc/to/uc.h) \
    $(wildcard include/config/rtw/tx/npath/en.h) \
    $(wildcard include/config/rtw/path/div.h) \
    $(wildcard include/config/active/tpc/report.h) \
    $(wildcard include/config/regd/src/from/os.h) \
    $(wildcard include/config/ieee80211/band/6ghz.h) \
    $(wildcard include/config/adaptor/info/caching/file.h) \
    $(wildcard include/config/layer2/roaming.h) \
    $(wildcard include/config/80211d.h) \
    $(wildcard include/config/txpwr/limit.h) \
    $(wildcard include/config/ieee80211/band/5ghz.h) \
    $(wildcard include/config/load/phy/para/from/file.h) \
    $(wildcard include/config/rtw/acs.h) \
    $(wildcard include/config/dfs/master.h) \
    $(wildcard include/config/rtw/napi.h) \
    $(wildcard include/config/rtw/napi/dynamic.h) \
    $(wildcard include/config/rtw/gro.h) \
    $(wildcard include/config/support/trx/shared.h) \
    $(wildcard include/config/advance/ota.h) \
    $(wildcard include/config/fw/offload/param/init.h) \
    $(wildcard include/config/dynamic/soml.h) \
    $(wildcard include/config/fw/handle/txbcn.h) \
    $(wildcard include/config/tdmadig.h) \
    $(wildcard include/config/rtl8822c/xcap/new/policy.h) \
    $(wildcard include/config/bsh/proc.h) \
    $(wildcard include/config/dbg/counter.h) \
    $(wildcard include/config/client/port/cfg.h) \
    $(wildcard include/config/iface/number.h) \
    $(wildcard include/config/protsel/macsleep.h) \
    $(wildcard include/config/80211ax/he.h) \
    $(wildcard include/config/dfs.h) \
    $(wildcard include/config/dfs/slave/with/radar/detect.h) \
    $(wildcard include/config/mbssid/cam.h) \
    $(wildcard include/config/fw/multi/port/support.h) \
    $(wildcard include/config/hw/p0/tsf/sync.h) \
    $(wildcard include/config/rtl8814b.h) \
    $(wildcard include/config/syson/indirect/access.h) \
    $(wildcard include/config/support/multi/bcn.h) \
    $(wildcard include/config/swtimer/based/txbcn.h) \
    $(wildcard include/config/rtw/wifi/hal.h) \
    $(wildcard include/config/sdio/tx/enable/aval/int.h) \
    $(wildcard include/config/usb/vendor/req/mutex.h) \
    $(wildcard include/config/usb/vendor/req/buffer/prealloc.h) \
    $(wildcard include/config/platform/rtk129x.h) \
    $(wildcard include/config/rtw/tpt/mode.h) \
    $(wildcard include/config/protsel/port.h) \
    $(wildcard include/config/protsel/atimdtim.h) \
    $(wildcard include/config/tsf/sync.h) \
    $(wildcard include/config/bt/coexist/socket/trx.h) \
    $(wildcard include/config/event/thread/mode.h) \
    $(wildcard include/config/xmit/thread/mode.h) \
    $(wildcard include/config/recv/thread/mode.h) \
    $(wildcard include/config/tx/amsdu.h) \
    $(wildcard include/config/rtw/cfgvendor/random/mac/oui.h) \
    $(wildcard include/config/rtw/scan/rand.h) \
    $(wildcard include/config/pno/set/debug.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/drv_conf.h \
    $(wildcard include/config/rssi/priority.h) \
    $(wildcard include/config/ap.h) \
    $(wildcard include/config/rtw/repeater/son/id.h) \
    $(wildcard include/config/rtw/repeater/son/root.h) \
    $(wildcard include/config/roaming/flag.h) \
    $(wildcard include/config/power/saving.h) \
    $(wildcard include/config/rtw/roam/quickscan.h) \
    $(wildcard include/config/rtw/roam/quickscan/th.h) \
    $(wildcard include/config/radio/work.h) \
    $(wildcard include/config/rtw/wifi/hal/debug.h) \
    $(wildcard include/config/rtw/cfgvendor/llstats.h) \
    $(wildcard include/config/rtw/cfgvendor/rssimonitor.h) \
    $(wildcard include/config/rtw/cfgvendor/wifi/logger.h) \
    $(wildcard include/config/rtw/cfgvendor/wifi/offload.h) \
    $(wildcard include/config/rtw/hostapd/acs.h) \
    $(wildcard include/config/kernel/patch/external/auth.h) \
    $(wildcard include/config/validate/ssid.h) \
    $(wildcard include/config/has/earlysuspend.h) \
    $(wildcard include/config/resume/in/workqueue.h) \
    $(wildcard include/config/android/power.h) \
    $(wildcard include/config/wakelock.h) \
    $(wildcard include/config/vendor/req/retry.h) \
    $(wildcard include/config/monitor/mode/xmit.h) \
    $(wildcard include/config/customer/alibaba/general.h) \
    $(wildcard include/config/customer01/smart/antenna.h) \
    $(wildcard include/config/rtw/data/bmc/to/uc.h) \
    $(wildcard include/config/limited/ap/num.h) \
    $(wildcard include/config/rtw/ap/src/b2u/flags.h) \
    $(wildcard include/config/rtw/ap/fwd/b2u/flags.h) \
    $(wildcard include/config/rtw/unasoc/sta/mode/of/stype.h) \
    $(wildcard include/config/rtw/nlrtw.h) \
    $(wildcard include/config/rtw/mesh/acnode/prevent.h) \
    $(wildcard include/config/rtw/mesh/offch/cand.h) \
    $(wildcard include/config/rtw/mesh/peer/blacklist.h) \
    $(wildcard include/config/rtw/mesh/cto/mgate/blacklist.h) \
    $(wildcard include/config/rtw/mesh/cto/mgate/carrier.h) \
    $(wildcard include/config/rtw/mpm/tx/ies/sync/bss.h) \
    $(wildcard include/config/rtw/mesh/aek.h) \
    $(wildcard include/config/rtw/msrc/b2u/flags.h) \
    $(wildcard include/config/rtw/mfwd/b2u/flags.h) \
    $(wildcard include/config/scan/backop.h) \
    $(wildcard include/config/tx/aclt/flags.h) \
    $(wildcard include/config/tx/aclt/conf/default.h) \
    $(wildcard include/config/tx/aclt/conf/ap/m2u.h) \
    $(wildcard include/config/tx/aclt/conf/mesh.h) \
    $(wildcard include/config/rtw/hiq/filter.h) \
    $(wildcard include/config/rtw/adaptivity/en.h) \
    $(wildcard include/config/rtw/adaptivity/mode.h) \
    $(wildcard include/config/rtw/adaptivity/th/l2h/ini.h) \
    $(wildcard include/config/rtw/adaptivity/th/edcca/hl/diff.h) \
    $(wildcard include/config/rtw/excl/chs.h) \
    $(wildcard include/config/rtw/excl/chs/6g.h) \
    $(wildcard include/config/rtw/country/ie/slave/en/role.h) \
    $(wildcard include/config/rtw/country/ie/slave/en/ifbmp.h) \
    $(wildcard include/config/rtl8821a.h) \
    $(wildcard include/config/rtl8821c.h) \
    $(wildcard include/config/rtl8812a.h) \
    $(wildcard include/config/rtl8822b.h) \
    $(wildcard include/config/rtl8814a.h) \
    $(wildcard include/config/rtw/dfs/region/domain.h) \
    $(wildcard include/config/txpwr/by/rate/en.h) \
    $(wildcard include/config/txpwr/limit/en.h) \
    $(wildcard include/config/rtw/chplan.h) \
    $(wildcard include/config/rtw/chplan/6g.h) \
    $(wildcard include/config/calibrate/tx/power/by/regulatory.h) \
    $(wildcard include/config/calibrate/tx/power/to/max.h) \
    $(wildcard include/config/rtw/active/tpc/report.h) \
    $(wildcard include/config/rtw/regd/src.h) \
    $(wildcard include/config/rtw/ipcam/application.h) \
    $(wildcard include/config/rtw/customize/beedca.h) \
    $(wildcard include/config/rtw/customize/bwmode.h) \
    $(wildcard include/config/rtw/customize/rlsta.h) \
    $(wildcard include/config/check/specific/ie/content.h) \
    $(wildcard include/config/customer/ezviz/chime2.h) \
    $(wildcard include/config/active/keep/alive/check.h) \
    $(wildcard include/config/extend/lowrate/txop.h) \
    $(wildcard include/config/rtw/rx/ampdu/sz/limit/1ss.h) \
    $(wildcard include/config/rtw/rx/ampdu/sz/limit/2ss.h) \
    $(wildcard include/config/rtw/rx/ampdu/sz/limit/3ss.h) \
    $(wildcard include/config/rtw/rx/ampdu/sz/limit/4ss.h) \
    $(wildcard include/config/rtw/target/tx/pwr/2g/a.h) \
    $(wildcard include/config/rtw/target/tx/pwr/2g/b.h) \
    $(wildcard include/config/rtw/target/tx/pwr/2g/c.h) \
    $(wildcard include/config/rtw/target/tx/pwr/2g/d.h) \
    $(wildcard include/config/rtw/target/tx/pwr/5g/a.h) \
    $(wildcard include/config/rtw/target/tx/pwr/5g/b.h) \
    $(wildcard include/config/rtw/target/tx/pwr/5g/c.h) \
    $(wildcard include/config/rtw/target/tx/pwr/5g/d.h) \
    $(wildcard include/config/rtw/antenna/gain.h) \
    $(wildcard include/config/rtw/amplifier/type/2g.h) \
    $(wildcard include/config/rtw/amplifier/type/5g.h) \
    $(wildcard include/config/rtw/rfe/type.h) \
    $(wildcard include/config/rtw/glna/type.h) \
    $(wildcard include/config/rtw/pll/ref/clk/sel.h) \
    $(wildcard include/config/hwmpcap/gen1.h) \
    $(wildcard include/config/hwmpcap/gen2.h) \
    $(wildcard include/config/hwmpcap/gen3.h) \
    $(wildcard include/config/mi/with/mbssid/cam.h) \
    $(wildcard include/config/runtime/port/switch.h) \
    $(wildcard include/config/port/based/txbcn.h) \
    $(wildcard include/config/port/based/hiq.h) \
    $(wildcard include/config/new/netdev/hdl.h) \
    $(wildcard include/config/mi/unique/macaddr/bit.h) \
    $(wildcard include/config/wow/pattern/hw/cam.h) \
    $(wildcard include/config/tsf/update/pause/factor.h) \
    $(wildcard include/config/tsf/update/restore/factor.h) \
    $(wildcard include/config/deauth/before/connect.h) \
    $(wildcard include/config/phdym/fw/fixrate.h) \
    $(wildcard include/config/rtw/sdio/release/irq.h) \
    $(wildcard include/config/usb/rx/aggregation.h) \
    $(wildcard include/config/ips/mode.h) \
    $(wildcard include/config/lps/pg.h) \
    $(wildcard include/config/lps/pg/ddma.h) \
    $(wildcard include/config/lps/lclk.h) \
    $(wildcard include/config/lps/mode.h) \
    $(wildcard include/config/war/offload.h) \
    $(wildcard include/config/offload/mdns/v4.h) \
    $(wildcard include/config/offload/mdns/v6.h) \
    $(wildcard include/config/pci/bcn/polling.h) \
    $(wildcard include/config/bcn/icf.h) \
    $(wildcard include/config/rtw/mgmt/queue.h) \
    $(wildcard include/config/pci/msi.h) \
    $(wildcard include/config/rtw/pci/msi/disable.h) \
    $(wildcard include/config/pci/dynamic/aspm/l1/latency.h) \
    $(wildcard include/config/pci/dynamic/aspm/link/ctrl.h) \
    $(wildcard include/config/pci/dynamic/aspm.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/autoconf.h \
    $(wildcard include/config/recv/reordering/ctrl.h) \
    $(wildcard include/config/cfg80211/force/compatible/2/6/37/under.h) \
    $(wildcard include/config/debug/cfg80211.h) \
    $(wildcard include/config/set/scan/deny/timer.h) \
    $(wildcard include/config/nativeap/mlme.h) \
    $(wildcard include/config/hostapd/mlme.h) \
    $(wildcard include/config/p2p/remove/group/info.h) \
    $(wildcard include/config/dbg/p2p.h) \
    $(wildcard include/config/p2p/ps.h) \
    $(wildcard include/config/p2p/ips.h) \
    $(wildcard include/config/p2p/op/chk/social/ch.h) \
    $(wildcard include/config/cfg80211/onechannel/under/concurrent.h) \
    $(wildcard include/config/p2p/chk/invite/ch/list.h) \
    $(wildcard include/config/p2p/invite/iot.h) \
    $(wildcard include/config/tdls/driver/setup.h) \
    $(wildcard include/config/tdls/autosetup.h) \
    $(wildcard include/config/tdls/autocheckalive.h) \
    $(wildcard include/config/antenna/diversity.h) \
    $(wildcard include/config/rtw/led.h) \
    $(wildcard include/config/rtw/sw/led.h) \
    $(wildcard include/config/xmit/ack.h) \
    $(wildcard include/config/tx/aggregation.h) \
    $(wildcard include/config/sdio/hook/dev/shutdown.h) \
    $(wildcard include/config/sdio/tx/format/dummy/auto.h) \
    $(wildcard include/config/sdio/rx/copy.h) \
    $(wildcard include/config/no/efuse.h) \
    $(wildcard include/config/no/fw.h) \
    $(wildcard include/config/two/mac/driver.h) \
    $(wildcard include/config/skb/copy.h) \
    $(wildcard include/config/new/signal/stat/process.h) \
    $(wildcard include/config/embedded/fwimg.h) \
    $(wildcard include/config/file/fwimg.h) \
    $(wildcard include/config/long/delay/issue.h) \
    $(wildcard include/config/patch/join/wrong/channel.h) \
    $(wildcard include/config/rtw/napi/v2.h) \
    $(wildcard include/config/mp/iwpriv/support.h) \
    $(wildcard include/config/check/leave/lps.h) \
    $(wildcard include/config/platform/intel/byt.h) \
    $(wildcard include/config/lps/slow/transition.h) \
    $(wildcard include/config/detect/cpwm/by/polling.h) \
    $(wildcard include/config/lps/rpwm/timer.h) \
    $(wildcard include/config/lps/lclk/wd/timer.h) \
    $(wildcard include/config/ips/check/in/wd.h) \
    $(wildcard include/config/swlps/in/ips.h) \
    $(wildcard include/config/fwlps/in/ips.h) \
    $(wildcard include/config/sdio/multi/function/coex.h) \
    $(wildcard include/config/gpio/wakeup.h) \
    $(wildcard include/config/hw/antenna/diversity.h) \
    $(wildcard include/config/ccv/fw.h) \
    $(wildcard include/config/disable/odm.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_ic_cfg.h \
    $(wildcard include/config/multidrv.h) \
    $(wildcard include/config/fw/c2h/pkt.h) \
    $(wildcard include/config/beamformer/fw/ndpa.h) \
    $(wildcard include/config/rts/full/bw.h) \
    $(wildcard include/config/rtw/mac/hidden/rpt.h) \
    $(wildcard include/config/ampdu/pretx/cd.h) \
    $(wildcard include/config/p2p/ps/noa/use/macid/sleep.h) \
    $(wildcard include/config/nb/value.h) \
    $(wildcard include/config/wow/pattern/in/txfifo.h) \
    $(wildcard include/config/stop/resume/bcn/by/txpause.h) \
    $(wildcard include/config/fw/correct/bcn.h) \
    $(wildcard include/config/fw/offload/set/txpwr/idx.h) \
    $(wildcard include/config/gtk/ol.h) \
    $(wildcard include/config/ap/port/swap.h) \
    $(wildcard include/config/tcp/csum/offload/tx.h) \
    $(wildcard include/config/rtw/netif/sg.h) \
    $(wildcard include/config/tcp/csum/offload/rx.h) \
    $(wildcard include/config/mcc/mode/v2.h) \
    $(wildcard include/config/mcc/phydm/offload.h) \
    $(wildcard include/config/bcn/recv/time.h) \
    $(wildcard include/config/lps/ack.h) \
    $(wildcard include/config/txpwr/pg/with/tssi/offset.h) \
    $(wildcard include/config/support/dynamic/txpwr.h) \
    $(wildcard include/config/phy/capability/query.h) \
    $(wildcard include/config/rtl8814c.h) \
    $(wildcard include/config/has/hw/var/bcn/ctrl/addr.h) \
    $(wildcard include/config/has/hw/var/bcn/func.h) \
    $(wildcard include/config/has/hw/var/mlme/disconnect.h) \
    $(wildcard include/config/has/hw/var/mlme/join.h) \
    $(wildcard include/config/has/hw/var/correct/tsf.h) \
    $(wildcard include/config/has/tx/beacon/pause.h) \
    $(wildcard include/config/write/bcn/len/to/fw.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/basic_types.h \
  include/generated/uapi/linux/version.h \
  include/linux/types.h \
    $(wildcard include/config/have/uid16.h) \
    $(wildcard include/config/uid16.h) \
    $(wildcard include/config/arch/dma/addr/t/64bit.h) \
    $(wildcard include/config/phys/addr/t/64bit.h) \
    $(wildcard include/config/64bit.h) \
  include/uapi/linux/types.h \
  arch/riscv/include/generated/uapi/asm/types.h \
  include/uapi/asm-generic/types.h \
  include/asm-generic/int-ll64.h \
  include/uapi/asm-generic/int-ll64.h \
  arch/riscv/include/uapi/asm/bitsperlong.h \
  include/asm-generic/bitsperlong.h \
  include/uapi/asm-generic/bitsperlong.h \
  include/uapi/linux/posix_types.h \
  include/linux/stddef.h \
  include/uapi/linux/stddef.h \
  include/linux/compiler_types.h \
  arch/riscv/include/generated/uapi/asm/posix_types.h \
  include/uapi/asm-generic/posix_types.h \
  include/linux/module.h \
    $(wildcard include/config/modules.h) \
    $(wildcard include/config/sysfs.h) \
    $(wildcard include/config/modules/tree/lookup.h) \
    $(wildcard include/config/livepatch.h) \
    $(wildcard include/config/unused/symbols.h) \
    $(wildcard include/config/module/sig.h) \
    $(wildcard include/config/generic/bug.h) \
    $(wildcard include/config/kallsyms.h) \
    $(wildcard include/config/smp.h) \
    $(wildcard include/config/tracepoints.h) \
    $(wildcard include/config/tree/srcu.h) \
    $(wildcard include/config/bpf/events.h) \
    $(wildcard include/config/jump/label.h) \
    $(wildcard include/config/tracing.h) \
    $(wildcard include/config/event/tracing.h) \
    $(wildcard include/config/ftrace/mcount/record.h) \
    $(wildcard include/config/kprobes.h) \
    $(wildcard include/config/have/static/call/inline.h) \
    $(wildcard include/config/module/unload.h) \
    $(wildcard include/config/constructors.h) \
    $(wildcard include/config/function/error/injection.h) \
  include/linux/list.h \
    $(wildcard include/config/debug/list.h) \
  include/linux/poison.h \
    $(wildcard include/config/illegal/pointer/value.h) \
    $(wildcard include/config/page/poisoning/zero.h) \
  include/linux/const.h \
  include/vdso/const.h \
  include/uapi/linux/const.h \
  include/linux/kernel.h \
    $(wildcard include/config/preempt/voluntary.h) \
    $(wildcard include/config/debug/atomic/sleep.h) \
    $(wildcard include/config/preempt/rt.h) \
    $(wildcard include/config/mmu.h) \
    $(wildcard include/config/prove/locking.h) \
    $(wildcard include/config/panic/timeout.h) \
  include/linux/limits.h \
  include/uapi/linux/limits.h \
  include/vdso/limits.h \
  include/linux/linkage.h \
    $(wildcard include/config/arch/use/sym/annotations.h) \
  include/linux/stringify.h \
  include/linux/export.h \
    $(wildcard include/config/modversions.h) \
    $(wildcard include/config/module/rel/crcs.h) \
    $(wildcard include/config/have/arch/prel32/relocations.h) \
    $(wildcard include/config/trim/unused/ksyms.h) \
  arch/riscv/include/asm/linkage.h \
  include/linux/compiler.h \
    $(wildcard include/config/trace/branch/profiling.h) \
    $(wildcard include/config/profile/all/branches.h) \
    $(wildcard include/config/stack/validation.h) \
  arch/riscv/include/generated/asm/rwonce.h \
  include/asm-generic/rwonce.h \
  include/linux/kasan-checks.h \
    $(wildcard include/config/kasan.h) \
  include/linux/kcsan-checks.h \
    $(wildcard include/config/kcsan.h) \
    $(wildcard include/config/kcsan/ignore/atomics.h) \
  include/linux/bitops.h \
  include/linux/bits.h \
  include/vdso/bits.h \
  include/linux/build_bug.h \
  arch/riscv/include/asm/bitops.h \
  include/linux/irqflags.h \
    $(wildcard include/config/trace/irqflags.h) \
    $(wildcard include/config/irqsoff/tracer.h) \
    $(wildcard include/config/preempt/tracer.h) \
    $(wildcard include/config/trace/irqflags/support.h) \
  include/linux/typecheck.h \
  arch/riscv/include/asm/irqflags.h \
  arch/riscv/include/asm/processor.h \
    $(wildcard include/config/vector/emu.h) \
  include/vdso/processor.h \
  arch/riscv/include/asm/vdso/processor.h \
  arch/riscv/include/asm/barrier.h \
  include/asm-generic/barrier.h \
  arch/riscv/include/asm/ptrace.h \
  arch/riscv/include/uapi/asm/ptrace.h \
  arch/riscv/include/asm/csr.h \
    $(wildcard include/config/vector/1/0.h) \
    $(wildcard include/config/riscv/m/mode.h) \
  arch/riscv/include/asm/asm.h \
  arch/riscv/include/generated/asm/percpu.h \
  include/asm-generic/percpu.h \
    $(wildcard include/config/debug/preempt.h) \
    $(wildcard include/config/have/setup/per/cpu/area.h) \
  include/linux/threads.h \
    $(wildcard include/config/nr/cpus.h) \
    $(wildcard include/config/base/small.h) \
  include/linux/percpu-defs.h \
    $(wildcard include/config/debug/force/weak/per/cpu.h) \
    $(wildcard include/config/amd/mem/encrypt.h) \
  include/asm-generic/bitops/__ffs.h \
  include/asm-generic/bitops/ffz.h \
  include/asm-generic/bitops/fls.h \
  include/asm-generic/bitops/__fls.h \
  include/asm-generic/bitops/fls64.h \
  include/asm-generic/bitops/find.h \
    $(wildcard include/config/generic/find/first/bit.h) \
  include/asm-generic/bitops/sched.h \
  include/asm-generic/bitops/ffs.h \
  include/asm-generic/bitops/hweight.h \
  include/asm-generic/bitops/arch_hweight.h \
  include/asm-generic/bitops/const_hweight.h \
  include/asm-generic/bitops/non-atomic.h \
  include/asm-generic/bitops/le.h \
  arch/riscv/include/uapi/asm/byteorder.h \
  include/linux/byteorder/little_endian.h \
  include/uapi/linux/byteorder/little_endian.h \
  include/linux/swab.h \
  include/uapi/linux/swab.h \
  arch/riscv/include/generated/uapi/asm/swab.h \
  include/uapi/asm-generic/swab.h \
  include/linux/byteorder/generic.h \
  include/asm-generic/bitops/ext2-atomic.h \
  include/linux/log2.h \
    $(wildcard include/config/arch/has/ilog2/u32.h) \
    $(wildcard include/config/arch/has/ilog2/u64.h) \
  include/linux/minmax.h \
  include/linux/printk.h \
    $(wildcard include/config/message/loglevel/default.h) \
    $(wildcard include/config/console/loglevel/default.h) \
    $(wildcard include/config/console/loglevel/quiet.h) \
    $(wildcard include/config/early/printk.h) \
    $(wildcard include/config/printk/nmi.h) \
    $(wildcard include/config/printk.h) \
    $(wildcard include/config/dynamic/debug.h) \
    $(wildcard include/config/dynamic/debug/core.h) \
  include/linux/init.h \
    $(wildcard include/config/strict/kernel/rwx.h) \
    $(wildcard include/config/strict/module/rwx.h) \
  include/linux/kern_levels.h \
  include/linux/cache.h \
    $(wildcard include/config/arch/has/cache/line/size.h) \
  include/uapi/linux/kernel.h \
  include/uapi/linux/sysinfo.h \
  arch/riscv/include/asm/cache.h \
  include/linux/ratelimit_types.h \
  include/uapi/linux/param.h \
  arch/riscv/include/generated/uapi/asm/param.h \
  include/asm-generic/param.h \
    $(wildcard include/config/hz.h) \
  include/uapi/asm-generic/param.h \
  include/linux/spinlock_types.h \
    $(wildcard include/config/debug/spinlock.h) \
    $(wildcard include/config/debug/lock/alloc.h) \
  include/linux/spinlock_types_up.h \
  include/linux/lockdep_types.h \
    $(wildcard include/config/prove/raw/lock/nesting.h) \
    $(wildcard include/config/preempt/lock.h) \
    $(wildcard include/config/lockdep.h) \
    $(wildcard include/config/lock/stat.h) \
  include/linux/rwlock_types.h \
  include/linux/dynamic_debug.h \
  arch/riscv/include/generated/asm/div64.h \
  include/asm-generic/div64.h \
  include/linux/stat.h \
  arch/riscv/include/generated/uapi/asm/stat.h \
  include/uapi/asm-generic/stat.h \
  include/uapi/linux/stat.h \
  include/linux/time.h \
    $(wildcard include/config/arch/uses/gettimeoffset.h) \
    $(wildcard include/config/posix/timers.h) \
  include/linux/math64.h \
    $(wildcard include/config/arch/supports/int128.h) \
  include/vdso/math64.h \
  include/linux/time64.h \
  include/vdso/time64.h \
  include/uapi/linux/time.h \
  include/uapi/linux/time_types.h \
  include/linux/time32.h \
  include/linux/timex.h \
  include/uapi/linux/timex.h \
  arch/riscv/include/asm/timex.h \
  include/vdso/time32.h \
  include/vdso/time.h \
  include/linux/uidgid.h \
    $(wildcard include/config/multiuser.h) \
    $(wildcard include/config/user/ns.h) \
  include/linux/highuid.h \
  include/linux/kmod.h \
  include/linux/umh.h \
  include/linux/gfp.h \
    $(wildcard include/config/highmem.h) \
    $(wildcard include/config/zone/dma.h) \
    $(wildcard include/config/zone/dma32.h) \
    $(wildcard include/config/zone/device.h) \
    $(wildcard include/config/numa.h) \
    $(wildcard include/config/pm/sleep.h) \
    $(wildcard include/config/contig/alloc.h) \
    $(wildcard include/config/cma.h) \
  include/linux/mmdebug.h \
    $(wildcard include/config/debug/vm.h) \
    $(wildcard include/config/debug/virtual.h) \
    $(wildcard include/config/debug/vm/pgflags.h) \
  include/linux/bug.h \
    $(wildcard include/config/bug/on/data/corruption.h) \
  arch/riscv/include/asm/bug.h \
    $(wildcard include/config/generic/bug/relative/pointers.h) \
    $(wildcard include/config/debug/bugverbose.h) \
  include/asm-generic/bug.h \
    $(wildcard include/config/bug.h) \
  include/linux/instrumentation.h \
    $(wildcard include/config/debug/entry.h) \
  include/linux/mmzone.h \
    $(wildcard include/config/force/max/zoneorder.h) \
    $(wildcard include/config/memory/isolation.h) \
    $(wildcard include/config/zsmalloc.h) \
    $(wildcard include/config/shadow/call/stack.h) \
    $(wildcard include/config/memcg.h) \
    $(wildcard include/config/sparsemem.h) \
    $(wildcard include/config/memory/hotplug.h) \
    $(wildcard include/config/compaction.h) \
    $(wildcard include/config/discontigmem.h) \
    $(wildcard include/config/transparent/hugepage.h) \
    $(wildcard include/config/flat/node/mem/map.h) \
    $(wildcard include/config/page/extension.h) \
    $(wildcard include/config/deferred/struct/page/init.h) \
    $(wildcard include/config/have/memoryless/nodes.h) \
    $(wildcard include/config/need/multiple/nodes.h) \
    $(wildcard include/config/flatmem.h) \
    $(wildcard include/config/sparsemem/vmemmap.h) \
    $(wildcard include/config/sparsemem/extreme.h) \
    $(wildcard include/config/memory/hotremove.h) \
    $(wildcard include/config/have/arch/pfn/valid.h) \
    $(wildcard include/config/holes/in/zone.h) \
    $(wildcard include/config/arch/has/holes/memorymodel.h) \
  include/linux/spinlock.h \
    $(wildcard include/config/preemption.h) \
  include/linux/preempt.h \
    $(wildcard include/config/preempt/count.h) \
    $(wildcard include/config/trace/preempt/toggle.h) \
    $(wildcard include/config/preempt/notifiers.h) \
  arch/riscv/include/generated/asm/preempt.h \
  include/asm-generic/preempt.h \
  include/linux/thread_info.h \
    $(wildcard include/config/thread/info/in/task.h) \
    $(wildcard include/config/have/arch/within/stack/frames.h) \
    $(wildcard include/config/hardened/usercopy.h) \
  include/linux/restart_block.h \
  arch/riscv/include/asm/current.h \
  arch/riscv/include/asm/thread_info.h \
    $(wildcard include/config/set/fs.h) \
  arch/riscv/include/asm/page.h \
    $(wildcard include/config/page/offset.h) \
  include/linux/pfn.h \
  include/asm-generic/memory_model.h \
  include/asm-generic/getorder.h \
  include/linux/bottom_half.h \
  include/linux/lockdep.h \
    $(wildcard include/config/debug/locking/api/selftests.h) \
  include/linux/smp.h \
    $(wildcard include/config/up/late/init.h) \
  include/linux/errno.h \
  include/uapi/linux/errno.h \
  arch/riscv/include/generated/uapi/asm/errno.h \
  include/uapi/asm-generic/errno.h \
  include/uapi/asm-generic/errno-base.h \
  include/linux/cpumask.h \
    $(wildcard include/config/cpumask/offstack.h) \
    $(wildcard include/config/hotplug/cpu.h) \
    $(wildcard include/config/debug/per/cpu/maps.h) \
  include/linux/bitmap.h \
  include/linux/string.h \
    $(wildcard include/config/binary/printf.h) \
    $(wildcard include/config/fortify/source.h) \
  include/uapi/linux/string.h \
  arch/riscv/include/asm/string.h \
  include/linux/atomic.h \
  arch/riscv/include/asm/atomic.h \
    $(wildcard include/config/generic/atomic64.h) \
  arch/riscv/include/asm/cmpxchg.h \
  arch/riscv/include/asm/fence.h \
  include/linux/atomic-fallback.h \
  include/asm-generic/atomic-long.h \
  include/linux/smp_types.h \
  include/linux/llist.h \
    $(wildcard include/config/arch/have/nmi/safe/cmpxchg.h) \
  arch/riscv/include/asm/mmiowb.h \
  include/asm-generic/mmiowb.h \
    $(wildcard include/config/mmiowb.h) \
  include/linux/spinlock_up.h \
  include/linux/rwlock.h \
    $(wildcard include/config/preempt.h) \
  include/linux/spinlock_api_up.h \
  include/linux/wait.h \
  include/uapi/linux/wait.h \
  include/linux/numa.h \
    $(wildcard include/config/nodes/shift.h) \
    $(wildcard include/config/numa/keep/meminfo.h) \
  include/linux/seqlock.h \
  include/linux/mutex.h \
    $(wildcard include/config/mutex/spin/on/owner.h) \
    $(wildcard include/config/debug/mutexes.h) \
  include/linux/osq_lock.h \
  include/linux/debug_locks.h \
  include/linux/ww_mutex.h \
    $(wildcard include/config/debug/ww/mutex/slowpath.h) \
  include/linux/nodemask.h \
  include/linux/pageblock-flags.h \
    $(wildcard include/config/hugetlb/page.h) \
    $(wildcard include/config/hugetlb/page/size/variable.h) \
  include/linux/page-flags-layout.h \
    $(wildcard include/config/numa/balancing.h) \
    $(wildcard include/config/kasan/sw/tags.h) \
  include/generated/bounds.h \
  include/linux/mm_types.h \
    $(wildcard include/config/have/aligned/struct/page.h) \
    $(wildcard include/config/userfaultfd.h) \
    $(wildcard include/config/swap.h) \
    $(wildcard include/config/have/arch/compat/mmap/bases.h) \
    $(wildcard include/config/membarrier.h) \
    $(wildcard include/config/aio.h) \
    $(wildcard include/config/mmu/notifier.h) \
    $(wildcard include/config/arch/want/batched/unmap/tlb/flush.h) \
    $(wildcard include/config/iommu/support.h) \
  include/linux/mm_types_task.h \
    $(wildcard include/config/split/ptlock/cpus.h) \
    $(wildcard include/config/arch/enable/split/pmd/ptlock.h) \
  include/linux/auxvec.h \
  include/uapi/linux/auxvec.h \
  arch/riscv/include/uapi/asm/auxvec.h \
  include/linux/rbtree.h \
  include/linux/rcupdate.h \
    $(wildcard include/config/preempt/rcu.h) \
    $(wildcard include/config/tiny/rcu.h) \
    $(wildcard include/config/rcu/stall/common.h) \
    $(wildcard include/config/no/hz/full.h) \
    $(wildcard include/config/rcu/nocb/cpu.h) \
    $(wildcard include/config/tasks/rcu/generic.h) \
    $(wildcard include/config/tasks/rcu.h) \
    $(wildcard include/config/tasks/rcu/trace.h) \
    $(wildcard include/config/tasks/rude/rcu.h) \
    $(wildcard include/config/tree/rcu.h) \
    $(wildcard include/config/debug/objects/rcu/head.h) \
    $(wildcard include/config/prove/rcu.h) \
    $(wildcard include/config/rcu/boost.h) \
    $(wildcard include/config/arch/weak/release/acquire.h) \
  include/linux/rcutree.h \
  include/linux/rwsem.h \
    $(wildcard include/config/rwsem/spin/on/owner.h) \
    $(wildcard include/config/debug/rwsems.h) \
  include/linux/err.h \
  include/linux/completion.h \
  include/linux/swait.h \
  include/linux/uprobes.h \
    $(wildcard include/config/uprobes.h) \
  include/linux/workqueue.h \
    $(wildcard include/config/debug/objects/work.h) \
    $(wildcard include/config/freezer.h) \
    $(wildcard include/config/wq/watchdog.h) \
  include/linux/timer.h \
    $(wildcard include/config/debug/objects/timers.h) \
    $(wildcard include/config/no/hz/common.h) \
  include/linux/ktime.h \
  include/linux/jiffies.h \
  include/vdso/jiffies.h \
  include/generated/timeconst.h \
  include/vdso/ktime.h \
  include/linux/timekeeping.h \
  include/linux/timekeeping32.h \
  include/linux/debugobjects.h \
    $(wildcard include/config/debug/objects.h) \
    $(wildcard include/config/debug/objects/free.h) \
  arch/riscv/include/asm/mmu.h \
  include/linux/page-flags.h \
    $(wildcard include/config/arch/uses/pg/uncached.h) \
    $(wildcard include/config/memory/failure.h) \
    $(wildcard include/config/idle/page/tracking.h) \
    $(wildcard include/config/thp/swap.h) \
    $(wildcard include/config/ksm.h) \
  include/linux/memory_hotplug.h \
    $(wildcard include/config/arch/has/add/pages.h) \
    $(wildcard include/config/have/arch/nodedata/extension.h) \
    $(wildcard include/config/have/bootmem/info/node.h) \
  include/linux/notifier.h \
  include/linux/srcu.h \
    $(wildcard include/config/tiny/srcu.h) \
    $(wildcard include/config/srcu.h) \
  include/linux/rcu_segcblist.h \
  include/linux/srcutree.h \
  include/linux/rcu_node_tree.h \
    $(wildcard include/config/rcu/fanout.h) \
    $(wildcard include/config/rcu/fanout/leaf.h) \
  include/linux/topology.h \
    $(wildcard include/config/use/percpu/numa/node/id.h) \
    $(wildcard include/config/sched/smt.h) \
  include/linux/arch_topology.h \
    $(wildcard include/config/generic/arch/topology.h) \
  include/linux/percpu.h \
    $(wildcard include/config/need/per/cpu/embed/first/chunk.h) \
    $(wildcard include/config/need/per/cpu/page/first/chunk.h) \
  arch/riscv/include/generated/asm/topology.h \
  include/asm-generic/topology.h \
  include/linux/sysctl.h \
    $(wildcard include/config/sysctl.h) \
  include/uapi/linux/sysctl.h \
  include/linux/elf.h \
    $(wildcard include/config/arch/use/gnu/property.h) \
    $(wildcard include/config/arch/have/elf/prot.h) \
  arch/riscv/include/asm/elf.h \
  include/uapi/linux/elf.h \
  include/uapi/linux/elf-em.h \
  include/linux/compat.h \
    $(wildcard include/config/arch/has/syscall/wrapper.h) \
    $(wildcard include/config/x86/x32/abi.h) \
    $(wildcard include/config/compat/old/sigaction.h) \
    $(wildcard include/config/odd/rt/sigaction.h) \
  include/linux/sem.h \
    $(wildcard include/config/sysvipc.h) \
  include/uapi/linux/sem.h \
  include/linux/ipc.h \
  include/linux/rhashtable-types.h \
  include/uapi/linux/ipc.h \
  arch/riscv/include/generated/uapi/asm/ipcbuf.h \
  include/uapi/asm-generic/ipcbuf.h \
  include/linux/refcount.h \
  arch/riscv/include/generated/uapi/asm/sembuf.h \
  include/uapi/asm-generic/sembuf.h \
  include/linux/socket.h \
    $(wildcard include/config/proc/fs.h) \
  arch/riscv/include/generated/uapi/asm/socket.h \
  include/uapi/asm-generic/socket.h \
  arch/riscv/include/generated/uapi/asm/sockios.h \
  include/uapi/asm-generic/sockios.h \
  include/uapi/linux/sockios.h \
  include/linux/uio.h \
    $(wildcard include/config/arch/has/uaccess/flushcache.h) \
    $(wildcard include/config/arch/has/copy/mc.h) \
  include/uapi/linux/uio.h \
  include/uapi/linux/socket.h \
  include/uapi/linux/if.h \
  include/uapi/linux/libc-compat.h \
  include/uapi/linux/hdlc/ioctl.h \
  include/linux/fs.h \
    $(wildcard include/config/read/only/thp/for/fs.h) \
    $(wildcard include/config/fs/posix/acl.h) \
    $(wildcard include/config/security.h) \
    $(wildcard include/config/cgroup/writeback.h) \
    $(wildcard include/config/ima.h) \
    $(wildcard include/config/file/locking.h) \
    $(wildcard include/config/fsnotify.h) \
    $(wildcard include/config/fs/encryption.h) \
    $(wildcard include/config/fs/verity.h) \
    $(wildcard include/config/epoll.h) \
    $(wildcard include/config/unicode.h) \
    $(wildcard include/config/quota.h) \
    $(wildcard include/config/fs/dax.h) \
    $(wildcard include/config/mandatory/file/locking.h) \
    $(wildcard include/config/block.h) \
    $(wildcard include/config/migration.h) \
  include/linux/wait_bit.h \
  include/linux/kdev_t.h \
  include/uapi/linux/kdev_t.h \
  include/linux/dcache.h \
  include/linux/rculist.h \
    $(wildcard include/config/prove/rcu/list.h) \
  include/linux/rculist_bl.h \
  include/linux/list_bl.h \
  include/linux/bit_spinlock.h \
  include/linux/lockref.h \
    $(wildcard include/config/arch/use/cmpxchg/lockref.h) \
  include/linux/stringhash.h \
    $(wildcard include/config/dcache/word/access.h) \
  include/linux/hash.h \
    $(wildcard include/config/have/arch/hash.h) \
  include/linux/path.h \
  include/linux/list_lru.h \
    $(wildcard include/config/memcg/kmem.h) \
  include/linux/shrinker.h \
  include/linux/radix-tree.h \
  include/linux/xarray.h \
    $(wildcard include/config/xarray/multi.h) \
  include/linux/kconfig.h \
  include/linux/local_lock.h \
  include/linux/local_lock_internal.h \
  include/linux/pid.h \
  include/linux/capability.h \
  include/uapi/linux/capability.h \
  include/linux/semaphore.h \
  include/linux/fcntl.h \
    $(wildcard include/config/arch/32bit/off/t.h) \
  include/uapi/linux/fcntl.h \
  arch/riscv/include/generated/uapi/asm/fcntl.h \
  include/uapi/asm-generic/fcntl.h \
  include/uapi/linux/openat2.h \
  include/linux/migrate_mode.h \
  include/linux/percpu-rwsem.h \
  include/linux/rcuwait.h \
  include/linux/sched/signal.h \
    $(wildcard include/config/sched/autogroup.h) \
    $(wildcard include/config/bsd/process/acct.h) \
    $(wildcard include/config/taskstats.h) \
    $(wildcard include/config/audit.h) \
    $(wildcard include/config/stack/growsup.h) \
  include/linux/signal.h \
  include/linux/signal_types.h \
    $(wildcard include/config/old/sigaction.h) \
  include/uapi/linux/signal.h \
  arch/riscv/include/generated/uapi/asm/signal.h \
  include/asm-generic/signal.h \
  include/uapi/asm-generic/signal.h \
  include/uapi/asm-generic/signal-defs.h \
  arch/riscv/include/uapi/asm/sigcontext.h \
  arch/riscv/include/generated/uapi/asm/siginfo.h \
  include/uapi/asm-generic/siginfo.h \
  include/linux/sched.h \
    $(wildcard include/config/virt/cpu/accounting/native.h) \
    $(wildcard include/config/sched/info.h) \
    $(wildcard include/config/schedstats.h) \
    $(wildcard include/config/fair/group/sched.h) \
    $(wildcard include/config/rt/group/sched.h) \
    $(wildcard include/config/rt/mutexes.h) \
    $(wildcard include/config/uclamp/task.h) \
    $(wildcard include/config/uclamp/buckets/count.h) \
    $(wildcard include/config/cgroup/sched.h) \
    $(wildcard include/config/blk/dev/io/trace.h) \
    $(wildcard include/config/tasks/trace/rcu.h) \
    $(wildcard include/config/psi.h) \
    $(wildcard include/config/compat/brk.h) \
    $(wildcard include/config/cgroups.h) \
    $(wildcard include/config/blk/cgroup.h) \
    $(wildcard include/config/stackprotector.h) \
    $(wildcard include/config/arch/has/scaled/cputime.h) \
    $(wildcard include/config/virt/cpu/accounting/gen.h) \
    $(wildcard include/config/posix/cputimers.h) \
    $(wildcard include/config/posix/cpu/timers/task/work.h) \
    $(wildcard include/config/keys.h) \
    $(wildcard include/config/detect/hung/task.h) \
    $(wildcard include/config/io/uring.h) \
    $(wildcard include/config/auditsyscall.h) \
    $(wildcard include/config/ubsan.h) \
    $(wildcard include/config/ubsan/trap.h) \
    $(wildcard include/config/task/xacct.h) \
    $(wildcard include/config/cpusets.h) \
    $(wildcard include/config/x86/cpu/resctrl.h) \
    $(wildcard include/config/futex.h) \
    $(wildcard include/config/perf/events.h) \
    $(wildcard include/config/rseq.h) \
    $(wildcard include/config/task/delay/acct.h) \
    $(wildcard include/config/fault/injection.h) \
    $(wildcard include/config/latencytop.h) \
    $(wildcard include/config/kunit.h) \
    $(wildcard include/config/function/graph/tracer.h) \
    $(wildcard include/config/kcov.h) \
    $(wildcard include/config/bcache.h) \
    $(wildcard include/config/vmap/stack.h) \
    $(wildcard include/config/gcc/plugin/stackleak.h) \
    $(wildcard include/config/x86/mce.h) \
    $(wildcard include/config/sched/cvitek.h) \
    $(wildcard include/config/arch/task/struct/on/stack.h) \
    $(wildcard include/config/debug/rseq.h) \
  include/uapi/linux/sched.h \
  include/linux/shm.h \
  include/uapi/linux/shm.h \
  include/uapi/asm-generic/hugetlb_encode.h \
  arch/riscv/include/generated/uapi/asm/shmbuf.h \
  include/uapi/asm-generic/shmbuf.h \
  arch/riscv/include/generated/asm/shmparam.h \
  include/asm-generic/shmparam.h \
  include/linux/kcov.h \
  include/uapi/linux/kcov.h \
  include/linux/plist.h \
    $(wildcard include/config/debug/plist.h) \
  include/linux/hrtimer.h \
    $(wildcard include/config/high/res/timers.h) \
    $(wildcard include/config/time/low/res.h) \
    $(wildcard include/config/timerfd.h) \
  include/linux/hrtimer_defs.h \
  include/linux/timerqueue.h \
  include/linux/seccomp.h \
    $(wildcard include/config/seccomp.h) \
    $(wildcard include/config/have/arch/seccomp/filter.h) \
    $(wildcard include/config/seccomp/filter.h) \
    $(wildcard include/config/checkpoint/restore.h) \
  include/uapi/linux/seccomp.h \
  arch/riscv/include/asm/seccomp.h \
  arch/riscv/include/asm/unistd.h \
  arch/riscv/include/uapi/asm/unistd.h \
  include/uapi/asm-generic/unistd.h \
  include/asm-generic/seccomp.h \
  include/uapi/linux/unistd.h \
  include/linux/resource.h \
  include/uapi/linux/resource.h \
  arch/riscv/include/generated/uapi/asm/resource.h \
  include/asm-generic/resource.h \
  include/uapi/asm-generic/resource.h \
  include/linux/latencytop.h \
  include/linux/sched/prio.h \
  include/linux/sched/types.h \
  include/linux/task_io_accounting.h \
    $(wildcard include/config/task/io/accounting.h) \
  include/linux/posix-timers.h \
  include/linux/alarmtimer.h \
    $(wildcard include/config/rtc/class.h) \
  include/linux/task_work.h \
  include/uapi/linux/rseq.h \
  include/linux/kcsan.h \
  include/linux/sched/jobctl.h \
  include/linux/sched/task.h \
    $(wildcard include/config/have/exit/thread.h) \
    $(wildcard include/config/arch/wants/dynamic/task/struct.h) \
    $(wildcard include/config/have/arch/thread/struct/whitelist.h) \
  include/linux/uaccess.h \
  include/linux/fault-inject-usercopy.h \
    $(wildcard include/config/fault/injection/usercopy.h) \
  include/linux/instrumented.h \
  arch/riscv/include/asm/uaccess.h \
  arch/riscv/include/asm/pgtable.h \
    $(wildcard include/config/va/bits.h) \
  include/linux/sizes.h \
  arch/riscv/include/asm/pgtable-bits.h \
  include/asm-generic/pgtable-nopud.h \
  include/asm-generic/pgtable-nop4d.h \
  arch/riscv/include/asm/tlbflush.h \
    $(wildcard include/config/no/sfence/vma.h) \
  arch/riscv/include/asm/smp.h \
  include/linux/irqreturn.h \
  arch/riscv/include/asm/pgtable-64.h \
  arch/riscv/include/generated/asm/extable.h \
  include/asm-generic/extable.h \
  include/linux/cred.h \
    $(wildcard include/config/debug/credentials.h) \
  include/linux/key.h \
    $(wildcard include/config/key/notifications.h) \
    $(wildcard include/config/net.h) \
  include/linux/assoc_array.h \
    $(wildcard include/config/associative/array.h) \
  include/linux/sched/user.h \
    $(wildcard include/config/fanotify.h) \
    $(wildcard include/config/posix/mqueue.h) \
    $(wildcard include/config/bpf/syscall.h) \
    $(wildcard include/config/watch/queue.h) \
  include/linux/ratelimit.h \
  include/linux/rcu_sync.h \
  include/linux/delayed_call.h \
  include/linux/uuid.h \
  include/uapi/linux/uuid.h \
  include/linux/errseq.h \
  include/linux/ioprio.h \
  include/linux/sched/rt.h \
  include/linux/iocontext.h \
  include/linux/fs_types.h \
  include/uapi/linux/fs.h \
  include/uapi/linux/ioctl.h \
  arch/riscv/include/generated/uapi/asm/ioctl.h \
  include/asm-generic/ioctl.h \
  include/uapi/asm-generic/ioctl.h \
  include/linux/quota.h \
    $(wildcard include/config/quota/netlink/interface.h) \
  include/linux/percpu_counter.h \
  include/uapi/linux/dqblk_xfs.h \
  include/linux/dqblk_v1.h \
  include/linux/dqblk_v2.h \
  include/linux/dqblk_qtree.h \
  include/linux/projid.h \
  include/uapi/linux/quota.h \
  include/linux/nfs_fs_i.h \
  include/uapi/linux/aio_abi.h \
  arch/riscv/include/asm/compat.h \
  include/linux/sched/task_stack.h \
    $(wildcard include/config/debug/stack/usage.h) \
  include/uapi/linux/magic.h \
  include/asm-generic/compat.h \
    $(wildcard include/config/compat/for/u64/alignment.h) \
  arch/riscv/include/uapi/asm/elf.h \
  arch/riscv/include/asm/cacheinfo.h \
  include/linux/cacheinfo.h \
    $(wildcard include/config/acpi/pptt.h) \
  include/linux/cpu.h \
    $(wildcard include/config/pm/sleep/smp.h) \
    $(wildcard include/config/pm/sleep/smp/nonzero/cpu.h) \
    $(wildcard include/config/hotplug/smt.h) \
  include/linux/node.h \
    $(wildcard include/config/hmem/reporting.h) \
    $(wildcard include/config/memory/hotplug/sparse.h) \
    $(wildcard include/config/hugetlbfs.h) \
  include/linux/device.h \
    $(wildcard include/config/debug/devres.h) \
    $(wildcard include/config/energy/model.h) \
    $(wildcard include/config/generic/msi/irq/domain.h) \
    $(wildcard include/config/pinctrl.h) \
    $(wildcard include/config/generic/msi/irq.h) \
    $(wildcard include/config/dma/ops.h) \
    $(wildcard include/config/dma/declare/coherent.h) \
    $(wildcard include/config/dma/cma.h) \
    $(wildcard include/config/arch/has/sync/dma/for/device.h) \
    $(wildcard include/config/arch/has/sync/dma/for/cpu.h) \
    $(wildcard include/config/arch/has/sync/dma/for/cpu/all.h) \
    $(wildcard include/config/dma/ops/bypass.h) \
    $(wildcard include/config/of.h) \
    $(wildcard include/config/devtmpfs.h) \
    $(wildcard include/config/sysfs/deprecated.h) \
  include/linux/dev_printk.h \
  include/linux/energy_model.h \
  include/linux/jump_label.h \
    $(wildcard include/config/have/arch/jump/label/relative.h) \
  include/linux/kobject.h \
    $(wildcard include/config/uevent/helper.h) \
    $(wildcard include/config/debug/kobject/release.h) \
  include/linux/sysfs.h \
  include/linux/kernfs.h \
    $(wildcard include/config/kernfs.h) \
  include/linux/idr.h \
  include/linux/kobject_ns.h \
  include/linux/kref.h \
  include/linux/sched/cpufreq.h \
    $(wildcard include/config/cpu/freq.h) \
  include/linux/sched/topology.h \
    $(wildcard include/config/sched/debug.h) \
    $(wildcard include/config/sched/mc.h) \
  include/linux/sched/idle.h \
  include/linux/ioport.h \
    $(wildcard include/config/io/strict/devmem.h) \
  include/linux/klist.h \
  include/linux/pm.h \
    $(wildcard include/config/vt/console/sleep.h) \
    $(wildcard include/config/pm.h) \
    $(wildcard include/config/pm/clk.h) \
    $(wildcard include/config/pm/generic/domains.h) \
  include/linux/overflow.h \
  include/linux/device/bus.h \
    $(wildcard include/config/acpi.h) \
  include/linux/device/class.h \
  include/linux/device/driver.h \
  arch/riscv/include/generated/asm/device.h \
  include/asm-generic/device.h \
  include/linux/pm_wakeup.h \
  include/linux/cpuhotplug.h \
  include/linux/moduleparam.h \
    $(wildcard include/config/alpha.h) \
    $(wildcard include/config/ia64.h) \
    $(wildcard include/config/ppc64.h) \
  include/linux/rbtree_latch.h \
  include/linux/error-injection.h \
  include/asm-generic/error-injection.h \
  include/linux/tracepoint-defs.h \
  include/linux/static_key.h \
  include/linux/static_call_types.h \
  arch/riscv/include/asm/module.h \
    $(wildcard include/config/module/sections.h) \
  include/asm-generic/module.h \
    $(wildcard include/config/have/mod/arch/specific.h) \
    $(wildcard include/config/modules/use/elf/rel.h) \
    $(wildcard include/config/modules/use/elf/rela.h) \
  include/linux/utsname.h \
    $(wildcard include/config/uts/ns.h) \
    $(wildcard include/config/proc/sysctl.h) \
  include/linux/nsproxy.h \
  include/linux/ns_common.h \
  include/uapi/linux/utsname.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/osdep_service.h \
    $(wildcard include/config/use/vmalloc.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/osdep_service_linux.h \
    $(wildcard include/config/net/radio.h) \
    $(wildcard include/config/ieee80211/ht/addt/info.h) \
    $(wildcard include/config/efuse/config/file.h) \
  include/linux/slab.h \
    $(wildcard include/config/debug/slab.h) \
    $(wildcard include/config/failslab.h) \
    $(wildcard include/config/have/hardened/usercopy/allocator.h) \
    $(wildcard include/config/slab.h) \
    $(wildcard include/config/slub.h) \
    $(wildcard include/config/slob.h) \
  include/linux/percpu-refcount.h \
  include/linux/kasan.h \
    $(wildcard include/config/kasan/vmalloc.h) \
    $(wildcard include/config/kasan/generic.h) \
    $(wildcard include/config/kasan/inline.h) \
  include/linux/namei.h \
  include/linux/netdevice.h \
    $(wildcard include/config/dcb.h) \
    $(wildcard include/config/hyperv/net.h) \
    $(wildcard include/config/wlan.h) \
    $(wildcard include/config/ax25.h) \
    $(wildcard include/config/mac80211/mesh.h) \
    $(wildcard include/config/net/ipip.h) \
    $(wildcard include/config/net/ipgre.h) \
    $(wildcard include/config/ipv6/sit.h) \
    $(wildcard include/config/ipv6/tunnel.h) \
    $(wildcard include/config/rps.h) \
    $(wildcard include/config/netpoll.h) \
    $(wildcard include/config/xps.h) \
    $(wildcard include/config/xdp/sockets.h) \
    $(wildcard include/config/bql.h) \
    $(wildcard include/config/rfs/accel.h) \
    $(wildcard include/config/fcoe.h) \
    $(wildcard include/config/xfrm/offload.h) \
    $(wildcard include/config/net/poll/controller.h) \
    $(wildcard include/config/libfcoe.h) \
    $(wildcard include/config/net/l3/master/dev.h) \
    $(wildcard include/config/ipv6.h) \
    $(wildcard include/config/tls/device.h) \
    $(wildcard include/config/vlan/8021q.h) \
    $(wildcard include/config/net/dsa.h) \
    $(wildcard include/config/tipc.h) \
    $(wildcard include/config/irda.h) \
    $(wildcard include/config/atalk.h) \
    $(wildcard include/config/decnet.h) \
    $(wildcard include/config/mpls/routing.h) \
    $(wildcard include/config/net/cls/act.h) \
    $(wildcard include/config/netfilter/ingress.h) \
    $(wildcard include/config/net/sched.h) \
    $(wildcard include/config/garp.h) \
    $(wildcard include/config/mrp.h) \
    $(wildcard include/config/cgroup/net/prio.h) \
    $(wildcard include/config/macsec.h) \
    $(wildcard include/config/net/flow/limit.h) \
    $(wildcard include/config/ethtool/netlink.h) \
  include/linux/delay.h \
  arch/riscv/include/asm/delay.h \
  include/linux/prefetch.h \
  include/linux/dynamic_queue_limits.h \
  include/linux/ethtool.h \
  include/uapi/linux/ethtool.h \
  include/linux/if_ether.h \
  include/linux/skbuff.h \
    $(wildcard include/config/nf/conntrack.h) \
    $(wildcard include/config/bridge/netfilter.h) \
    $(wildcard include/config/net/tc/skb/ext.h) \
    $(wildcard include/config/skb/extensions.h) \
    $(wildcard include/config/ipv6/ndisc/nodetype.h) \
    $(wildcard include/config/net/switchdev.h) \
    $(wildcard include/config/net/redirect.h) \
    $(wildcard include/config/net/rx/busy/poll.h) \
    $(wildcard include/config/network/secmark.h) \
    $(wildcard include/config/have/efficient/unaligned/access.h) \
    $(wildcard include/config/network/phy/timestamping.h) \
    $(wildcard include/config/xfrm.h) \
    $(wildcard include/config/mptcp.h) \
    $(wildcard include/config/netfilter/xt/target/trace.h) \
    $(wildcard include/config/nf/tables.h) \
    $(wildcard include/config/ip/vs.h) \
  include/linux/bvec.h \
  include/linux/mm.h \
    $(wildcard include/config/have/arch/mmap/rnd/bits.h) \
    $(wildcard include/config/have/arch/mmap/rnd/compat/bits.h) \
    $(wildcard include/config/mem/soft/dirty.h) \
    $(wildcard include/config/arch/uses/high/vma/flags.h) \
    $(wildcard include/config/arch/has/pkeys.h) \
    $(wildcard include/config/ppc.h) \
    $(wildcard include/config/x86.h) \
    $(wildcard include/config/parisc.h) \
    $(wildcard include/config/sparc64.h) \
    $(wildcard include/config/arm64.h) \
    $(wildcard include/config/arm64/mte.h) \
    $(wildcard include/config/shmem.h) \
    $(wildcard include/config/dev/pagemap/ops.h) \
    $(wildcard include/config/device/private.h) \
    $(wildcard include/config/pci/p2pdma.h) \
    $(wildcard include/config/arch/has/pte/special.h) \
    $(wildcard include/config/arch/has/pte/devmap.h) \
    $(wildcard include/config/debug/vm/rb.h) \
    $(wildcard include/config/page/poisoning.h) \
    $(wildcard include/config/init/on/alloc/default/on.h) \
    $(wildcard include/config/init/on/free/default/on.h) \
    $(wildcard include/config/debug/pagealloc.h) \
    $(wildcard include/config/arch/has/set/direct/map.h) \
    $(wildcard include/config/hibernation.h) \
    $(wildcard include/config/mapping/dirty/helpers.h) \
  include/linux/mmap_lock.h \
  include/linux/range.h \
  include/linux/page_ext.h \
  include/linux/stacktrace.h \
    $(wildcard include/config/stacktrace.h) \
    $(wildcard include/config/arch/stackwalk.h) \
    $(wildcard include/config/have/reliable/stacktrace.h) \
  include/linux/stackdepot.h \
  include/linux/page_ref.h \
    $(wildcard include/config/debug/page/ref.h) \
  include/linux/memremap.h \
  include/linux/pgtable.h \
    $(wildcard include/config/pgtable/levels.h) \
    $(wildcard include/config/highpte.h) \
    $(wildcard include/config/have/arch/transparent/hugepage/pud.h) \
    $(wildcard include/config/have/arch/soft/dirty.h) \
    $(wildcard include/config/arch/enable/thp/migration.h) \
    $(wildcard include/config/have/arch/huge/vmap.h) \
    $(wildcard include/config/x86/espfix64.h) \
  include/asm-generic/pgtable_uffd.h \
    $(wildcard include/config/have/arch/userfaultfd/wp.h) \
  include/linux/huge_mm.h \
  include/linux/sched/coredump.h \
    $(wildcard include/config/core/dump/default/elf/headers.h) \
  include/linux/vmstat.h \
    $(wildcard include/config/vm/event/counters.h) \
    $(wildcard include/config/debug/tlbflush.h) \
    $(wildcard include/config/debug/vm/vmacache.h) \
  include/linux/vm_event_item.h \
    $(wildcard include/config/memory/balloon.h) \
    $(wildcard include/config/balloon/compaction.h) \
  include/linux/net.h \
  include/linux/random.h \
    $(wildcard include/config/arch/random.h) \
  include/linux/once.h \
  include/uapi/linux/random.h \
  include/linux/irqnr.h \
  include/uapi/linux/irqnr.h \
  include/linux/prandom.h \
  include/linux/sockptr.h \
  include/uapi/linux/net.h \
  include/linux/textsearch.h \
  include/net/checksum.h \
  arch/riscv/include/generated/asm/checksum.h \
  include/asm-generic/checksum.h \
  include/linux/dma-mapping.h \
    $(wildcard include/config/dma/api/debug.h) \
    $(wildcard include/config/has/dma.h) \
    $(wildcard include/config/need/dma/map/state.h) \
  include/linux/dma-direction.h \
  include/linux/scatterlist.h \
    $(wildcard include/config/need/sg/dma/length.h) \
    $(wildcard include/config/debug/sg.h) \
    $(wildcard include/config/sgl/alloc.h) \
    $(wildcard include/config/arch/no/sg/chain.h) \
    $(wildcard include/config/sg/pool.h) \
  arch/riscv/include/asm/io.h \
  arch/riscv/include/generated/asm/early_ioremap.h \
  include/asm-generic/early_ioremap.h \
    $(wildcard include/config/generic/early/ioremap.h) \
  arch/riscv/include/asm/mmio.h \
  include/asm-generic/io.h \
    $(wildcard include/config/generic/iomap.h) \
    $(wildcard include/config/generic/ioremap.h) \
    $(wildcard include/config/has/ioport/map.h) \
    $(wildcard include/config/virt/to/bus.h) \
  include/asm-generic/pci_iomap.h \
    $(wildcard include/config/pci.h) \
    $(wildcard include/config/no/generic/pci/ioport/map.h) \
    $(wildcard include/config/generic/pci/iomap.h) \
  include/linux/logic_pio.h \
    $(wildcard include/config/indirect/pio.h) \
  include/linux/fwnode.h \
  include/linux/vmalloc.h \
  arch/riscv/include/asm/vmalloc.h \
  include/linux/mem_encrypt.h \
    $(wildcard include/config/arch/has/mem/encrypt.h) \
  include/linux/netdev_features.h \
  include/linux/sched/clock.h \
    $(wildcard include/config/have/unstable/sched/clock.h) \
    $(wildcard include/config/irq/time/accounting.h) \
  include/net/flow_dissector.h \
  include/linux/in6.h \
  include/uapi/linux/in6.h \
  include/linux/siphash.h \
  include/uapi/linux/if_ether.h \
  include/linux/splice.h \
  include/linux/pipe_fs_i.h \
  include/uapi/linux/if_packet.h \
  include/net/flow.h \
  include/linux/netfilter/nf_conntrack_common.h \
  include/uapi/linux/netfilter/nf_conntrack_common.h \
  include/net/net_namespace.h \
    $(wildcard include/config/ieee802154/6lowpan.h) \
    $(wildcard include/config/ip/sctp.h) \
    $(wildcard include/config/ip/dccp.h) \
    $(wildcard include/config/netfilter.h) \
    $(wildcard include/config/nf/defrag/ipv6.h) \
    $(wildcard include/config/netfilter/netlink/acct.h) \
    $(wildcard include/config/nf/ct/netlink/timeout.h) \
    $(wildcard include/config/wext/core.h) \
    $(wildcard include/config/mpls.h) \
    $(wildcard include/config/can.h) \
    $(wildcard include/config/crypto/user.h) \
    $(wildcard include/config/net/ns.h) \
  include/net/netns/core.h \
  include/net/netns/mib.h \
    $(wildcard include/config/xfrm/statistics.h) \
    $(wildcard include/config/tls.h) \
  include/net/snmp.h \
  include/uapi/linux/snmp.h \
  include/linux/u64_stats_sync.h \
  arch/riscv/include/generated/asm/local64.h \
  include/asm-generic/local64.h \
  arch/riscv/include/generated/asm/local.h \
  include/asm-generic/local.h \
  include/net/netns/unix.h \
  include/net/netns/packet.h \
  include/net/netns/ipv4.h \
    $(wildcard include/config/ip/multiple/tables.h) \
    $(wildcard include/config/ip/route/classid.h) \
    $(wildcard include/config/ip/mroute.h) \
    $(wildcard include/config/ip/mroute/multiple/tables.h) \
    $(wildcard include/config/ip/route/multipath.h) \
  include/net/inet_frag.h \
  include/net/netns/ipv6.h \
    $(wildcard include/config/ipv6/multiple/tables.h) \
    $(wildcard include/config/ipv6/subtrees.h) \
    $(wildcard include/config/ipv6/mroute.h) \
    $(wildcard include/config/ipv6/mroute/multiple/tables.h) \
  include/net/dst_ops.h \
  include/uapi/linux/icmpv6.h \
  include/net/netns/nexthop.h \
  include/net/netns/ieee802154_6lowpan.h \
  include/net/netns/sctp.h \
  include/net/netns/dccp.h \
  include/net/netns/netfilter.h \
    $(wildcard include/config/netfilter/family/arp.h) \
    $(wildcard include/config/netfilter/family/bridge.h) \
    $(wildcard include/config/nf/defrag/ipv4.h) \
  include/linux/netfilter_defs.h \
  include/uapi/linux/netfilter.h \
  include/linux/in.h \
  include/uapi/linux/in.h \
  include/net/netns/x_tables.h \
    $(wildcard include/config/bridge/nf/ebtables.h) \
  include/net/netns/conntrack.h \
    $(wildcard include/config/nf/ct/proto/dccp.h) \
    $(wildcard include/config/nf/ct/proto/sctp.h) \
    $(wildcard include/config/nf/ct/proto/gre.h) \
    $(wildcard include/config/nf/conntrack/events.h) \
    $(wildcard include/config/nf/conntrack/labels.h) \
  include/linux/list_nulls.h \
  include/linux/netfilter/nf_conntrack_tcp.h \
  include/uapi/linux/netfilter/nf_conntrack_tcp.h \
  include/linux/netfilter/nf_conntrack_dccp.h \
  include/uapi/linux/netfilter/nf_conntrack_tuple_common.h \
  include/linux/netfilter/nf_conntrack_sctp.h \
  include/uapi/linux/netfilter/nf_conntrack_sctp.h \
  include/net/netns/nftables.h \
  include/net/netns/xfrm.h \
  include/uapi/linux/xfrm.h \
  include/net/netns/mpls.h \
  include/net/netns/can.h \
  include/net/netns/xdp.h \
  include/net/netns/bpf.h \
  include/linux/bpf-netns.h \
  include/uapi/linux/bpf.h \
    $(wildcard include/config/efficient/unaligned/access.h) \
    $(wildcard include/config/cgroup/net/classid.h) \
    $(wildcard include/config/bpf/kprobe/override.h) \
    $(wildcard include/config/bpf/lirc/mode2.h) \
    $(wildcard include/config/sock/cgroup/data.h) \
  include/uapi/linux/bpf_common.h \
  include/linux/seq_file_net.h \
  include/linux/seq_file.h \
  include/net/netprio_cgroup.h \
  include/linux/cgroup.h \
    $(wildcard include/config/cgroup/cpuacct.h) \
    $(wildcard include/config/cgroup/data.h) \
    $(wildcard include/config/cgroup/bpf.h) \
  include/uapi/linux/cgroupstats.h \
  include/uapi/linux/taskstats.h \
  include/linux/user_namespace.h \
    $(wildcard include/config/inotify/user.h) \
    $(wildcard include/config/persistent/keyrings.h) \
  include/linux/kernel_stat.h \
  include/linux/interrupt.h \
    $(wildcard include/config/irq/forced/threading.h) \
    $(wildcard include/config/generic/irq/probe.h) \
    $(wildcard include/config/irq/timings.h) \
  include/linux/hardirq.h \
  include/linux/context_tracking_state.h \
    $(wildcard include/config/context/tracking.h) \
  include/linux/ftrace_irq.h \
    $(wildcard include/config/hwlat/tracer.h) \
  include/linux/vtime.h \
    $(wildcard include/config/virt/cpu/accounting.h) \
  arch/riscv/include/generated/asm/hardirq.h \
  include/asm-generic/hardirq.h \
  include/linux/irq_cpustat.h \
  include/linux/irq.h \
    $(wildcard include/config/generic/irq/effective/aff/mask.h) \
    $(wildcard include/config/generic/irq/ipi.h) \
    $(wildcard include/config/irq/domain/hierarchy.h) \
    $(wildcard include/config/generic/irq/migration.h) \
    $(wildcard include/config/generic/pending/irq.h) \
    $(wildcard include/config/hardirqs/sw/resend.h) \
    $(wildcard include/config/generic/irq/legacy/alloc/hwirq.h) \
    $(wildcard include/config/generic/irq/legacy.h) \
    $(wildcard include/config/generic/irq/multi/handler.h) \
  include/linux/irqhandler.h \
  include/linux/io.h \
  arch/riscv/include/asm/irq.h \
  include/asm-generic/irq.h \
  arch/riscv/include/generated/asm/irq_regs.h \
  include/asm-generic/irq_regs.h \
  include/linux/irqdesc.h \
    $(wildcard include/config/generic/irq/debugfs.h) \
    $(wildcard include/config/sparse/irq.h) \
    $(wildcard include/config/handle/domain/irq.h) \
    $(wildcard include/config/irq/domain.h) \
  arch/riscv/include/generated/asm/hw_irq.h \
  include/asm-generic/hw_irq.h \
  arch/riscv/include/asm/sections.h \
  include/asm-generic/sections.h \
  include/linux/cgroup-defs.h \
  include/linux/bpf-cgroup.h \
  include/linux/bpf.h \
    $(wildcard include/config/bpf/jit.h) \
    $(wildcard include/config/bpf/stream/parser.h) \
    $(wildcard include/config/inet.h) \
  include/linux/file.h \
  include/linux/kallsyms.h \
    $(wildcard include/config/kallsyms/all.h) \
  include/linux/psi_types.h \
  include/linux/kthread.h \
  include/net/xdp.h \
  include/uapi/linux/neighbour.h \
  include/linux/netlink.h \
  include/net/scm.h \
    $(wildcard include/config/security/network.h) \
  include/linux/security.h \
    $(wildcard include/config/security/infiniband.h) \
    $(wildcard include/config/security/network/xfrm.h) \
    $(wildcard include/config/security/path.h) \
    $(wildcard include/config/securityfs.h) \
  include/linux/kernel_read_file.h \
  include/uapi/linux/netlink.h \
  include/uapi/linux/netdevice.h \
  include/linux/if_link.h \
  include/uapi/linux/if_link.h \
  include/uapi/linux/if_bonding.h \
  include/uapi/linux/pkt_cls.h \
  include/uapi/linux/pkt_sched.h \
  include/linux/hashtable.h \
  include/linux/inetdevice.h \
  include/linux/ip.h \
  include/uapi/linux/ip.h \
  include/linux/rtnetlink.h \
    $(wildcard include/config/net/ingress.h) \
    $(wildcard include/config/net/egress.h) \
  include/uapi/linux/rtnetlink.h \
  include/uapi/linux/if_addr.h \
  include/linux/circ_buf.h \
  include/linux/etherdevice.h \
  include/linux/crc32.h \
  include/linux/bitrev.h \
    $(wildcard include/config/have/arch/bitreverse.h) \
  arch/riscv/include/generated/asm/unaligned.h \
  include/asm-generic/unaligned.h \
  include/linux/unaligned/le_struct.h \
  include/linux/unaligned/packed_struct.h \
  include/linux/unaligned/be_byteshift.h \
  include/linux/unaligned/generic.h \
  include/linux/wireless.h \
  include/uapi/linux/wireless.h \
  include/net/iw_handler.h \
  include/net/addrconf.h \
    $(wildcard include/config/ipv6/mip6.h) \
  include/linux/ipv6.h \
    $(wildcard include/config/ipv6/router/pref.h) \
    $(wildcard include/config/ipv6/route/info.h) \
    $(wildcard include/config/ipv6/optimistic/dad.h) \
    $(wildcard include/config/ipv6/seg6/hmac.h) \
  include/uapi/linux/ipv6.h \
  include/linux/icmpv6.h \
    $(wildcard include/config/nf/nat.h) \
  include/linux/tcp.h \
    $(wildcard include/config/smc.h) \
    $(wildcard include/config/bpf.h) \
    $(wildcard include/config/tcp/md5sig.h) \
  include/linux/win_minmax.h \
  include/net/sock.h \
    $(wildcard include/config/sock/validate/xmit.h) \
  include/linux/page_counter.h \
  include/linux/memcontrol.h \
    $(wildcard include/config/memcg/swap.h) \
  include/linux/vmpressure.h \
  include/linux/eventfd.h \
    $(wildcard include/config/eventfd.h) \
  include/linux/writeback.h \
  include/linux/flex_proportions.h \
  include/linux/backing-dev-defs.h \
    $(wildcard include/config/debug/fs.h) \
  include/linux/blk_types.h \
    $(wildcard include/config/blk/cgroup/iocost.h) \
    $(wildcard include/config/blk/inline/encryption.h) \
    $(wildcard include/config/blk/dev/integrity.h) \
  include/linux/blk-cgroup.h \
  include/linux/blkdev.h \
    $(wildcard include/config/blk/rq/alloc/time.h) \
    $(wildcard include/config/blk/wbt.h) \
    $(wildcard include/config/blk/dev/zoned.h) \
    $(wildcard include/config/blk/dev/bsg.h) \
    $(wildcard include/config/blk/dev/throttling.h) \
    $(wildcard include/config/blk/debug/fs.h) \
  include/uapi/linux/major.h \
  include/linux/genhd.h \
    $(wildcard include/config/fail/make/request.h) \
    $(wildcard include/config/cdrom.h) \
  include/linux/pagemap.h \
  include/linux/highmem.h \
    $(wildcard include/config/x86/32.h) \
    $(wildcard include/config/debug/highmem.h) \
  arch/riscv/include/asm/cacheflush.h \
  include/asm-generic/cacheflush.h \
  arch/riscv/include/generated/asm/kmap_types.h \
  include/asm-generic/kmap_types.h \
  include/linux/hugetlb_inline.h \
  include/linux/mempool.h \
  include/linux/bio.h \
  include/linux/bsg.h \
  include/uapi/linux/bsg.h \
  include/uapi/linux/blkzoned.h \
  include/linux/elevator.h \
  include/linux/filter.h \
    $(wildcard include/config/bpf/jit/always/on.h) \
    $(wildcard include/config/have/ebpf/jit.h) \
  include/linux/set_memory.h \
    $(wildcard include/config/arch/has/set/memory.h) \
  arch/riscv/include/asm/set_memory.h \
  include/linux/if_vlan.h \
  include/uapi/linux/if_vlan.h \
  include/crypto/sha.h \
  include/net/sch_generic.h \
  include/uapi/linux/pkt_cls.h \
  include/net/gen_stats.h \
  include/uapi/linux/gen_stats.h \
  include/net/rtnetlink.h \
  include/net/netlink.h \
  include/net/flow_offload.h \
  include/uapi/linux/filter.h \
  include/linux/rculist_nulls.h \
  include/linux/poll.h \
  include/uapi/linux/poll.h \
  arch/riscv/include/generated/uapi/asm/poll.h \
  include/uapi/asm-generic/poll.h \
  include/uapi/linux/eventpoll.h \
  include/net/dst.h \
  include/net/neighbour.h \
  include/net/tcp_states.h \
  include/uapi/linux/net_tstamp.h \
  include/net/l3mdev.h \
  include/net/fib_rules.h \
  include/uapi/linux/fib_rules.h \
  include/net/fib_notifier.h \
  include/linux/indirect_call_wrapper.h \
  include/net/inet_connection_sock.h \
  include/net/inet_sock.h \
  include/linux/jhash.h \
  include/net/request_sock.h \
  include/net/netns/hash.h \
  include/net/inet_timewait_sock.h \
  include/net/timewait_sock.h \
  include/uapi/linux/tcp.h \
  include/linux/udp.h \
  include/uapi/linux/udp.h \
  include/net/if_inet6.h \
  include/net/ipv6.h \
  include/linux/jump_label_ratelimit.h \
  include/net/ndisc.h \
  include/net/ipv6_stubs.h \
  include/linux/if_arp.h \
    $(wildcard include/config/firewire/net.h) \
  include/uapi/linux/if_arp.h \
  include/uapi/linux/sched/types.h \
  include/net/ieee80211_radiotap.h \
  include/linux/ieee80211.h \
  include/net/cfg80211.h \
    $(wildcard include/config/cfg80211.h) \
    $(wildcard include/config/nl80211/testmode.h) \
    $(wildcard include/config/cfg80211/wext.h) \
  include/linux/debugfs.h \
  include/uapi/linux/nl80211.h \
  include/net/regulatory.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../os_dep/linux/rtw_rhashtable.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/drv_types_linux.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_byteorder.h \
    $(wildcard include/config/platform/mstar389.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/byteorder/little_endian.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/wlan_bssdef.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/wifi.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/ieee80211.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_debug.h \
    $(wildcard include/config/proc/debug.h) \
    $(wildcard include/config/huawei/proc.h) \
    $(wildcard include/config/rf4ce/coexist.h) \
    $(wildcard include/config/p2p/wowlan.h) \
    $(wildcard include/config/dbg/rf/cal.h) \
    $(wildcard include/config/ctrl/txss/by/tp.h) \
    $(wildcard include/config/lps/chk/by/tp.h) \
    $(wildcard include/config/support/static/smps.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/cmn_info/rtw_sta_info.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_rf.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../core/rtw_chplan.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_ht.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_cmd.h \
    $(wildcard include/config/fw/c2h/reg.h) \
    $(wildcard include/config/c2h/wk.h) \
    $(wildcard include/config/h2clbk.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/cmd_osdep.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_security.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_xmit.h \
    $(wildcard include/config/usb/tx/aggregation.h) \
    $(wildcard include/config/platform/arm/sunxi.h) \
    $(wildcard include/config/platform/arm/sun6i.h) \
    $(wildcard include/config/platform/arm/sun7i.h) \
    $(wildcard include/config/platform/arm/sun8i.h) \
    $(wildcard include/config/platform/arm/sun50iw1p1.h) \
    $(wildcard include/config/platform/mstar.h) \
    $(wildcard include/config/single/xmit/buf.h) \
    $(wildcard include/config/pci/tx/polling.h) \
    $(wildcard include/config/lps/poff.h) \
    $(wildcard include/config/trx/bd/arch.h) \
    $(wildcard include/config/64bit/dma.h) \
    $(wildcard include/config/sdio/tx/tasklet.h) \
    $(wildcard include/config/remove/dup/tx/state.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/xmit_osdep.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_recv.h \
    $(wildcard include/config/single/recv/buf.h) \
    $(wildcard include/config/platform/rtk390x.h) \
    $(wildcard include/config/usb/protect/rx/cloned/skb.h) \
    $(wildcard include/config/usb/interrupt/in/pipe.h) \
    $(wildcard include/config/rx/indicate/queue.h) \
    $(wildcard include/config/sdio/recvbuf/pwait.h) \
    $(wildcard include/config/sdio/recvbuf/aggregation.h) \
    $(wildcard include/config/sdio/recvbuf/aggregation/en.h) \
    $(wildcard include/config/sdio/recvbuf/pwait/runtime/adjust.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/cmn_info/rtw_sta_info.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_rm.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/recv_osdep.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_efuse.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_sreset.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_intf.h \
    $(wildcard include/config/wake/on/bt.h) \
    $(wildcard include/config/support/usb/int.h) \
    $(wildcard include/config/rfkill/poll.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_com.h \
    $(wildcard include/config/rf/power/trim.h) \
    $(wildcard include/config/tsf/reset/offload.h) \
    $(wildcard include/config/bcn/recovery.h) \
    $(wildcard include/config/bcn/xmit/protect.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/HalVerDef.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_pg.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_phy.h \
    $(wildcard include/config/rf/shadow/rw.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_phy_reg.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_com_reg.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_com_phycfg.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/hal_com_c2h.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_com_h2c.h \
    $(wildcard include/config/ra/dbg/cmd.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_com_led.h \
    $(wildcard include/config/rtw/sw/led/trx/da/classify.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/hal_dm.h \
    $(wildcard include/config/lps/pwr/tracking.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_qos.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_pwrctrl.h \
    $(wildcard include/config/platform/android/intel/x86.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_mlme.h \
    $(wildcard include/config/bcn/cnt/confirm/hdl.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/mlme_osdep.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_io.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_ioctl.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_ioctl_set.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_ioctl_query.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/osdep_intf.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../os_dep/linux/rtw_proc.h \
  include/linux/proc_fs.h \
    $(wildcard include/config/proc/pid/arch/status.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../os_dep/linux/nlrtw.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../os_dep/linux/ioctl_cfg80211.h \
    $(wildcard include/config/rtw/dynamic/ndev.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../os_dep/linux/wifi_regd.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../os_dep/linux/rtw_cfgvendor.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_eeprom.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/sta_info.h \
    $(wildcard include/config/rtw/pre/link/sta.h) \
    $(wildcard include/config/atmel/rc/patch.h) \
    $(wildcard include/config/auto/ap/mode.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_event.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_mlme_ext.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_mi.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtl8733b_hal.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_api.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_2_platform.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_type.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_hw_cfg.h \
    $(wildcard include/config/rtl8723a.h) \
    $(wildcard include/config/rtl8881a.h) \
    $(wildcard include/config/rtl8821b.h) \
    $(wildcard include/config/rtl8821bmp.h) \
    $(wildcard include/config/rtl8814amp.h) \
    $(wildcard include/config/rtl8195a.h) \
    $(wildcard include/config/rtl8196f.h) \
    $(wildcard include/config/rtl8197f.h) \
    $(wildcard include/config/rtl8198f.h) \
    $(wildcard include/config/rtl8197g.h) \
    $(wildcard include/config/rtl8812f.h) \
    $(wildcard include/config/rtl8852a.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_fw_info.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_intf_phy_cmd.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_state_machine.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_usb_reg.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_sdio_reg.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_pcie_reg.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_bit2.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_reg2.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_reg_8733b.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_bit_8733b.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_tx_desc_nic.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_tx_desc_buffer_nic.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_tx_desc_ie_nic.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_rx_desc_nic.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_tx_bd_nic.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_rx_bd_nic.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_fw_offload_c2h_nic.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_fw_offload_h2c_nic.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_h2c_extra_info_nic.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_original_c2h_nic.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_original_h2c_nic.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_tx_desc_chip.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_rx_desc_chip.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_tx_desc_buffer_chip.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/halmac-rs/halmac_tx_desc_ie_chip.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_mp.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtl8733bs_hal.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_ap.h \
    $(wildcard include/config/bmc/tx/rate/select.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_version.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_odm.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/phydm/phydm_types.h \
    $(wildcard include/config/rtl/triband/support.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_p2p.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_br_ext.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/ip.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/if_ether.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/ethernet.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/circ_buf.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_android.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_btcoex_wifionly.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_btcoex.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/rtw_roch.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/drv_types_sdio.h \
    $(wildcard include/config/platform/sprd.h) \
  include/linux/mmc/sdio_func.h \
  include/linux/mod_devicetable.h \
  include/linux/mmc/pm.h \
  include/linux/mmc/sdio_ids.h \
  include/linux/mmc/host.h \
    $(wildcard include/config/regulator.h) \
    $(wildcard include/config/fail/mmc/request.h) \
  include/linux/fault-inject.h \
    $(wildcard include/config/fault/injection/debug/fs.h) \
  include/linux/mmc/core.h \
  include/linux/mmc/card.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/sdio_osintf.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/sdio_ops.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/sdio_ops_linux.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/sdio_hal.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_precomp.h \
    $(wildcard include/config/sfw/supported.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_types.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/halrf_features.h \
    $(wildcard include/config/halrf/powertracking.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm.h \
    $(wildcard include/config/path/diversity.h) \
    $(wildcard include/config/phydm/antenna/diversity.h) \
    $(wildcard include/config/smart/antenna.h) \
    $(wildcard include/config/ant/detection.h) \
    $(wildcard include/config/dynamic/tx/twr.h) \
    $(wildcard include/config/psd/tool.h) \
    $(wildcard include/config/directional/bf.h) \
    $(wildcard include/config/mcc/dm.h) \
    $(wildcard include/config/phydm/dfs/master.h) \
    $(wildcard include/config/adaptive/soml.h) \
    $(wildcard include/config/hl/smart/antenna.h) \
    $(wildcard include/config/bb/phy/reg.h) \
    $(wildcard include/config/bb/agc/tab.h) \
    $(wildcard include/config/bb/agc/tab/2g.h) \
    $(wildcard include/config/bb/agc/tab/5g.h) \
    $(wildcard include/config/bb/phy/reg/pg.h) \
    $(wildcard include/config/bb/phy/reg/mp.h) \
    $(wildcard include/config/bb/agc/tab/diff.h) \
    $(wildcard include/config/bb/rf/cal/init.h) \
    $(wildcard include/config/rf/radio.h) \
    $(wildcard include/config/rf/txpwr/lmt.h) \
    $(wildcard include/config/rf/syn/radio.h) \
    $(wildcard include/config/fw/nic.h) \
    $(wildcard include/config/fw/nic/2.h) \
    $(wildcard include/config/fw/ap.h) \
    $(wildcard include/config/fw/ap/2.h) \
    $(wildcard include/config/fw/mp.h) \
    $(wildcard include/config/fw/wowlan.h) \
    $(wildcard include/config/fw/wowlan/2.h) \
    $(wildcard include/config/fw/ap/wowlan.h) \
    $(wildcard include/config/fw/bt.h) \
    $(wildcard include/config/dynamic/txcollision/th.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_pre_define.h \
    $(wildcard include/config/mu/jaguar/2.h) \
    $(wildcard include/config/mu/jaguar/3.h) \
    $(wildcard include/config/rfe/by/hw/info.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_features.h \
    $(wildcard include/config/run/in/drv.h) \
    $(wildcard include/config/powersaving.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_features_ce.h \
    $(wildcard include/config/receiver/blocking.h) \
    $(wildcard include/config/bw/indication.h) \
    $(wildcard include/config/8912f/spur/calibration.h) \
    $(wildcard include/config/8822b/spur/calibration.h) \
    $(wildcard include/config/s0s1/sw/antenna/diversity.h) \
    $(wildcard include/config/hl/smart/antenna/type1.h) \
    $(wildcard include/config/hl/smart/antenna/type2.h) \
    $(wildcard include/config/cumitek/smart/antenna.h) \
    $(wildcard include/config/ra/fw/dbg/code.h) \
    $(wildcard include/config/ra/dynamic/rty/limit.h) \
    $(wildcard include/config/bb/txbf/api.h) \
    $(wildcard include/config/phydm/debug/function.h) \
    $(wildcard include/config/dynamic/bypass/mode.h) \
    $(wildcard include/config/dynamic/bypass.h) \
    $(wildcard include/config/mu/rsoml.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_dig.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_soml.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_rainfo.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_cfotracking.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_adaptivity.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_dfs.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_ccx.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/txbf/phydm_hal_txbf_api.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_adc_sampling.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_psd.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_cck_pd.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_rssi_monitor.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_auto_dbg.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_math_lib.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_noisemonitor.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_api.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_pmac_tx_setting.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_mp.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_beamforming.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/txbf/halcomtxbf.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/txbf/haltxbfjaguar.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/txbf/haltxbf8192e.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/txbf/haltxbf8814a.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/txbf/haltxbf8822b.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/txbf/haltxbfinterface.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_regtable.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/halrf_iqk.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/halrf_dpk.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/halrf.h \
    $(wildcard include/config/2g/band/shift.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/hal/phydm/halrf/halrf_psd.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/halrf_powertracking.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/halphyrf_ce.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/hal/phydm/halrf/halrf_kfree.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/hal/phydm/halrf/halrf_powertracking_ce.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_hwconfig.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_phystatus.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_debug.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_regdefine11ac.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_regdefine11n.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_interface.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/phydm_reg.h \
    $(wildcard include/config/wlan/hal/8814ae.h) \
    $(wildcard include/config/wlan/hal/8198f.h) \
    $(wildcard include/config/wlan/hal/8822ce.h) \
    $(wildcard include/config/wlan/hal/8814be.h) \
    $(wildcard include/config/wlan/hal/8812fe.h) \
    $(wildcard include/config/wlan/hal/8197g.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/halrf_debug.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/rtl8733b/halhwimg8733b_bb.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/rtl8733b/halhwimg8733b_mac.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/rtl8733b/phydm_regconfig8733b.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/rtl8733b/halrf_8733b.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/rtl8733b/halhwimg8733b_rf.h \
    $(wildcard include/config/xxx/drv/dis.h) \
    $(wildcard include/config/8733b/drv/dis.h) \
    $(wildcard include/config/8733btssi/drv/dis.h) \
    $(wildcard include/config/8733b.h) \
    $(wildcard include/config/8733btssi.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/rtl8733b/version_rtl8733b_rf.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/rtl8733b/halrf_iqk_8733b.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/rtl8733b/halrf_dpk_8733b.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/rtl8733b/halrf_txgapk_8733b.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/rtl8733b/halrf_tssi_8733b.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/halrf/rtl8733b/halrf_rfk_init_8733b.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/rtl8733b/phydm_hal_api8733b.h \
    $(wildcard include/config/txagc/debug/8733b.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/rtl8733b/version_rtl8733b.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/phydm/rtl8733b/phydm_rtl8733b.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_data.h \
    $(wildcard include/config/single/img.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/../hal/phydm/phydm_precomp.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_btcoex.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_sdio_coex.h \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_btcoex_wifionly.h \
    $(wildcard include/config/btcoex/support/wifi/only/cfg.h) \
    $(wildcard include/config/btcoex/support/btc/cmn.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include/hal_sdio.h \
    $(wildcard include/config/sdio/chk/hci/resume.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/hal_halmac.h \
    $(wildcard include/config/halmac/rs.h) \
  /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/../../hal/halmac-rs/halmac_api.h \

/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/ioctl_linux.o: $(deps_/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/ioctl_linux.o)

$(deps_/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/os_dep/linux/ioctl_linux.o):
