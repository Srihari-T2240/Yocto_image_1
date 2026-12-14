SUMMARY = "Custom OPKG feed configuration"
LICENSE = "CLOSED"

SRC_URI = "file://base-feeds.conf"

S = "${WORKDIR}"

do_install() {
    install -d ${D}${sysconfdir}/opkg
    install -m 0644 ${WORKDIR}/base-feeds.conf ${D}${sysconfdir}/opkg/base-feeds.conf
}

FILES:${PN} += "${sysconfdir}/opkg/base-feeds.conf"