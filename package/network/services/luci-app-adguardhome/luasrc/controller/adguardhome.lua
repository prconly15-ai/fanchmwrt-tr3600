module("luci.controller.adguardhome", package.seeall)

function index()
	if not nixio.fs.access("/usr/bin/AdGuardHome/AdGuardHome") then
		return
	end

	entry({"admin", "services", "adguardhome"}, template("adguardhome/redirect"), _("AdGuard Home"), 80)
end
