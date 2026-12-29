# Copyright 2021-2025 Variscite
#
# SPDX-License-Identifier: BSD-3-Clause


# Startup and config files for use with IW612 wireless module

IW612_UTILS ?= "true"

iw612_utils:
	@[ $(SOCFAMILY) != IMX -o $(DISTROVARIANT) = base -o $(DISTROVARIANT) = tiny -o $(IW612_UTILS) = false ] && exit || \
	$(call fbprint_b,"iw612_utils") && \
	$(call repo-mngr,fetch,meta_variscite_bsp_imx) && \
	$(call repo-mngr,fetch,meta_variscite_bsp_common) && \
	"$(FBDIR)/tools/sync_pinned_repo" "$(PKGDIR)/meta_variscite_bsp_imx" $(repo_meta_variscite_bsp_imx_commit) && \
	"$(FBDIR)/tools/sync_pinned_repo" "$(PKGDIR)/meta_variscite_bsp_common" $(repo_meta_variscite_bsp_common_commit) && \
	IW612_DIR="$(PKGDIR)/meta_variscite_bsp_imx/recipes-connectivity/iw612-utils/iw612-utils/" && \
	IW612_FW_DIR="$(FBOUTDIR)/bsp/iw612_firmware/lib/firmware/nxp" && \
	install -d "$$IW612_FW_DIR" && \
	install -m 0644 $(PKGDIR)/meta_variscite_bsp_common/recipes-bsp/firmware-imx/firmware-nxp-wifi/var_wifi_mod_para.conf "$$IW612_FW_DIR/wifi_mod_para.conf" && \
	ln -sfn wifi_mod_para.conf "$$IW612_FW_DIR/var_wifi_mod_para.conf" && \
	install -d $(DESTDIR)/etc/bluetooth/variscite-bt.d && \
	install -d $(DESTDIR)/etc/openthread/variscite-ot.d && \
	install -d $(DESTDIR)/etc/wifi/variscite-wifi.d && \
	install -m 0755 $$IW612_DIR/$(MACHINE)/iw612-bt $(DESTDIR)/etc/bluetooth/variscite-bt.d && \
	install -m 0755 $$IW612_DIR/$(MACHINE)/iw612-ot $(DESTDIR)/etc/openthread/variscite-ot.d && \
	install -m 0755 $$IW612_DIR/$(MACHINE)/iw612-wifi $(DESTDIR)/etc/wifi/variscite-wifi.d && \
	$(call fbprint_d,"iw612_utils") \
