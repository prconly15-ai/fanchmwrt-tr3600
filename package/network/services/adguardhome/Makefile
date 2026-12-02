include $(TOPDIR)/rules.mk

PKG_NAME:=adguardhome
PKG_VERSION:=1.0.1
PKG_RELEASE:=2

PKG_SOURCE:=AdGuardHome_linux_arm64.tar.gz
PKG_SOURCE_URL:=https://github.com/AdguardTeam/AdGuardHome/releases/download/v$(PKG_VERSION)/
PKG_HASH:=65f64d207757b6335a79cae2c4de5576c61d42baefd09486dab4df8102ffd34e
PKG_BUILD_DIR:=$(BUILD_DIR)/$(PKG_NAME)-$(PKG_VERSION)

include $(INCLUDE_DIR)/package.mk

define Package/adguardhome
  SECTION:=net
  CATEGORY:=Network
  TITLE:=AdGuard Home DNS sinkhole
  URL:=https://github.com/AdguardTeam/AdGuardHome
  DEPENDS:=@aarch64
endef

define Package/adguardhome/description
 Official AdGuard Home ARM64 binary with an OpenWrt procd service.
 No DNS, DHCP, firewall, upstream, filter, credential or web-listener
 configuration is imposed by this package.
endef

define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
	$(TAR) -xzf $(DL_DIR)/$(PKG_SOURCE) -C $(PKG_BUILD_DIR) --strip-components=1
endef

define Build/Compile
endef

define Package/adguardhome/conffiles
/etc/AdGuardHome.yaml
endef

define Package/adguardhome/install
	$(INSTALL_DIR) $(1)/usr/bin/AdGuardHome
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_DIR) $(1)/etc/uci-defaults
	$(INSTALL_DIR) $(1)/etc/AdGuardHome
	set -eu; \
	BIN="$$$$(find "$(PKG_BUILD_DIR)" -type f -name AdGuardHome -perm -u+x -print -quit)"; \
	test -n "$$$$BIN"; \
	$(INSTALL_BIN) "$$$$BIN" $(1)/usr/bin/AdGuardHome/AdGuardHome
	$(INSTALL_BIN) ./files/adguardhome.init $(1)/etc/init.d/adguardhome
	$(INSTALL_BIN) ./files/99-adguardhome-enable $(1)/etc/uci-defaults/99-adguardhome-enable
	set -eu; \
	LICENSE="$$$$(find "$(PKG_BUILD_DIR)" -type f -iname LICENSE.txt -print -quit)"; \
	if [ -n "$$$$LICENSE" ]; then $(INSTALL_DATA) "$$$$LICENSE" $(1)/usr/bin/AdGuardHome/LICENSE.txt; fi
endef

define Package/adguardhome/postinst
#!/bin/sh
[ -n "$$IPKG_INSTROOT" ] || {
	/etc/init.d/adguardhome enable
	/etc/init.d/adguardhome start
}
exit 0
endef

$(eval $(call BuildPackage,adguardhome))
