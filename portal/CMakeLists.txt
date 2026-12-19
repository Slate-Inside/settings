# Device Portal: a small HTTPS service in Python (standard library
# only), off until it is turned on in System > Advanced. Its tests run
# from tests/test_device_portal.sh.
set(portal_dir ${KDE_INSTALL_DATADIR}/slate-settings/device-portal)
install(DIRECTORY slateportal static DESTINATION ${portal_dir}
        PATTERN __pycache__ EXCLUDE)
install(PROGRAMS device-portal DESTINATION ${SLATE_LIBEXECDIR})
install(FILES units/slate-device-portal.socket units/slate-device-portal.service
              units/slate-device-portal-discovery.service
              units/slate-device-portal-expire.timer units/slate-device-portal-expire.service
        DESTINATION ${KDE_INSTALL_SYSTEMDUSERUNITDIR})
install(FILES ufw/slate-device-portal DESTINATION ${KDE_INSTALL_FULL_SYSCONFDIR}/ufw/applications.d)
