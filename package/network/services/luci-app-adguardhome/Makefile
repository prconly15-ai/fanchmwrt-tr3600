include $(TOPDIR)/rules.mk

PKG_NAME:=luci-app-adguardhome
PKG_RELEASE:=1

include $(INCLUDE_DIR)/package.mk

define Package/luci-app-adguardhome
  SECTION:=luci
  CATEGORY:=LuCI
  SUBMENU:=3. Applications
  TITLE:=LuCI support for AdGuard Home
  DEPENDS:=+adguardhome +luci-base
  PKGARCH:=all
endef

# This package only installs LuCI files; it has no upstream build system.
define Build/Compile
endef

define Package/luci-app-adguardhome/install
	$(INSTALL_DIR) $(1)/usr/lib/lua/luci/controller
	$(INSTALL_DIR) $(1)/usr/lib/lua/luci/view/adguardhome
	$(INSTALL_DATA) ./luasrc/controller/adguardhome.lua $(1)/usr/lib/lua/luci/controller/adguardhome.lua
	$(INSTALL_DATA) ./luasrc/view/adguardhome/redirect.htm $(1)/usr/lib/lua/luci/view/adguardhome/redirect.htm
endef

$(eval $(call BuildPackage,luci-app-adguardhome))
