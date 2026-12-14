cmd_/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/core/mesh/rtw_mesh.o := riscv64-unknown-linux-gnu-gcc -Wp,-MMD,/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/core/mesh/.rtw_mesh.o.d -nostdinc -isystem /home/sivakumar/Music/LicheeRV-Nano-Build/host-tools/gcc/riscv64-linux-x86_64/bin/../lib/gcc/riscv64-unknown-linux-gnu/10.2.0/include -I./arch/riscv/include -I./arch/riscv/include/generated  -I./include -I./arch/riscv/include/uapi -I./arch/riscv/include/generated/uapi -I./include/uapi -I./include/generated/uapi -include ./include/linux/kconfig.h -include ./include/linux/compiler_types.h -D__KERNEL__ -fmacro-prefix-map=./= -Wall -Wundef -Werror=strict-prototypes -Wno-trigraphs -fno-strict-aliasing -fno-common -fshort-wchar -fno-PIE -Werror=implicit-function-declaration -Werror=implicit-int -Werror=return-type -Wno-format-security -std=gnu89 -mabi=lp64 -mno-ldd -march=rv64imac -Wa,-march=rv64imafdcv0p7 -mno-save-restore -DCONFIG_PAGE_OFFSET=0xffffffe000000000 -mcmodel=medany -mstrict-align -fno-delete-null-pointer-checks -Wno-frame-address -Wno-format-truncation -Wno-format-overflow -Wno-address-of-packed-member -Os -fno-allow-store-data-races -Wframe-larger-than=2048 -fstack-protector-strong -Wno-unused-but-set-variable -Wimplicit-fallthrough -Wno-unused-const-variable -fomit-frame-pointer -Wdeclaration-after-statement -Wvla -Wno-pointer-sign -Wno-stringop-truncation -Wno-zero-length-bounds -Wno-array-bounds -Wno-stringop-overflow -Wno-restrict -Wno-maybe-uninitialized -fno-strict-overflow -fno-stack-check -fconserve-stack -Werror=date-time -Werror=incompatible-pointer-types -Werror=designated-init -Wno-packed-not-aligned -O1 -Wno-unused-variable -Wno-date-time -I/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/include -I/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/platform -I/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/hal/btc -DCONFIG_AP_MODE -DCONFIG_P2P -DCONFIG_MP_INCLUDED -DCONFIG_POWER_SAVING -DCONFIG_BT_COEXIST -DCONFIG_EFUSE_CONFIG_FILE -DEFUSE_MAP_PATH=\"/system/etc/wifi/wifi_efuse_8733bs.map\" -DWIFIMAC_PATH=\"/data/wifimac.txt\" -DCONFIG_LOAD_PHY_PARA_FROM_FILE -DREALTEK_CONFIG_PATH=\"/lib/firmware/\" -DCONFIG_TXPWR_BY_RATE=1 -DCONFIG_TXPWR_BY_RATE_EN=1 -DCONFIG_TXPWR_LIMIT=1 -DCONFIG_TXPWR_LIMIT_EN=0 -DCONFIG_RTW_ADAPTIVITY_EN=0 -DCONFIG_RTW_ADAPTIVITY_MODE=0 -DCONFIG_IEEE80211W -DCONFIG_LAYER2_ROAMING -DCONFIG_ROAMING_FLAG=0x3 -DHIGH_ACTIVE_HST2DEV=0 -DCONFIG_RTW_SDIO_PM_KEEP_POWER -DCONFIG_BR_EXT '-DCONFIG_BR_EXT_BRNAME="'br0'"' -DCONFIG_RTW_NAPI -DCONFIG_RTW_GRO -DCONFIG_RTW_NETIF_SG -DCONFIG_PROC_DEBUG -DCONFIG_RTW_UP_MAPPING_RULE=0 -DDM_ODM_SUPPORT_TYPE=0x04 -DCONFIG_LITTLE_ENDIAN -DCONFIG_IOCTL_CFG80211 -DRTW_USE_CFG80211_STA_EVENT -I/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/hal/phydm -DCONFIG_RTL8733B -DCONFIG_HALMAC_RS -I/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/core/crypto  -DMODULE -mno-relax  -DKBUILD_BASENAME='"rtw_mesh"' -DKBUILD_MODNAME='"8733bs"' -c -o /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/core/mesh/rtw_mesh.o /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/core/mesh/rtw_mesh.c

source_/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/core/mesh/rtw_mesh.o := /home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/core/mesh/rtw_mesh.c

deps_/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/core/mesh/rtw_mesh.o := \
    $(wildcard include/config/rtw/mesh.h) \
    $(wildcard include/config/ieee80211w.h) \
    $(wildcard include/config/rtw/mesh/acnode/prevent.h) \
    $(wildcard include/config/rtw/mesh/cto/mgate/blacklist.h) \
    $(wildcard include/config/rtw/macaddr/acl.h) \
    $(wildcard include/config/rtw/mesh/peer/blacklist.h) \
    $(wildcard include/config/ioctl/cfg80211.h) \
    $(wildcard include/config/rtw/token/based/xmit.h) \
    $(wildcard include/config/rtw/mesh/offch/cand.h) \
    $(wildcard include/config/concurrent/mode.h) \
    $(wildcard include/config/rtw/mpm/tx/ies/sync/bss.h) \
    $(wildcard include/config/rtw/mesh/aek.h) \
    $(wildcard include/config/rtw/mesh/driver/aid.h) \
    $(wildcard include/config/rts/full/bw.h) \
    $(wildcard include/config/rtw/mesh/sta/del/disasoc.h) \
    $(wildcard include/config/slub.h) \
    $(wildcard include/config/slab.h) \
    $(wildcard include/config/rtw/mesh/add/root/chk.h) \
    $(wildcard include/config/rtw/mesh/data/bmc/to/uc.h) \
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

/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/core/mesh/rtw_mesh.o: $(deps_/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/core/mesh/rtw_mesh.o)

$(deps_/home/sivakumar/Pictures/LicheeRV-Nano-Build/osdrv/extdrv/wireless/rtl8733bs/core/mesh/rtw_mesh.o):
