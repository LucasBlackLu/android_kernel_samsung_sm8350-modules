# SPDX-License-Identifier: GPL-2.0-only
#
# Samsung Galaxy S21+ 5G (t2q / SM8350 / LAHAINA) vendor_dlkm module manifest
# Source: CLO 6.12 r70/LAHAINA (qcm6490 SDK vendor/qcom/opensource) + Samsung
# 5.4 techpack port staging.
#
# Kernel platform symbol on CLO 6.12 for the lahaina family is
# CONFIG_ARCH_YUPIK=y (see kernel_platform/soc-repo/configs/lahaina_perf.bzl).
# Paths below are relative to the modules repo root (qcom/opensource/<module>).
T2Q_MODULES ?= qcom/opensource

# ---------------------------------------------------------------------------
# Required vendor_dlkm modules and their .ko names
# ---------------------------------------------------------------------------
T2Q_VENDOR_KERNEL_MODULES := \
	$(T2Q_MODULES)/audio-kernel/q6_notifier_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/spf_core_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/audpkt_ion_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/gpr_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/audio_pkt_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/q6_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/adsp_loader_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/audio_prm_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/q6_pdr_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/pinctrl_lpi_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/swr_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/swr_ctrl_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/snd_event_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/wcd_core_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/mbhc_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/wcd9xxx_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/stub_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/bolero_cdc_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/machine_lahaina_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/va_macro_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/tx_macro_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/rx_macro_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/wsa_macro_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/wcd937x_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/wcd937x_slave_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/wsa883x_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/wcd938x_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/wcd938x_slave_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/swr_dmic_legacy_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/swr_haptics_dlkm.ko \
	$(T2Q_MODULES)/audio-kernel/hdmi_dlkm.ko \
	$(T2Q_MODULES)/camera-kernel/camera.ko \
	$(T2Q_MODULES)/display-drivers/msm_drm.ko \
	$(T2Q_MODULES)/video-driver/msm_video.ko \
	$(T2Q_MODULES)/dataipa/gsim.ko \
	$(T2Q_MODULES)/dataipa/ipam.ko \
	$(T2Q_MODULES)/dataipa/ipanetm.ko \
	$(T2Q_MODULES)/datarmnet/rmnet_core.ko \
	$(T2Q_MODULES)/datarmnet/rmnet_ctl.ko \
	$(T2Q_MODULES)/datarmnet-ext/rmnet_offload.ko \
	$(T2Q_MODULES)/datarmnet-ext/rmnet_perf_tether.ko \
	$(T2Q_MODULES)/datarmnet-ext/rmnet_perf.ko \
	$(T2Q_MODULES)/datarmnet-ext/rmnet_wlan.ko \
	$(T2Q_MODULES)/datarmnet-ext/rmnet_mem.ko \
	$(T2Q_MODULES)/datarmnet-ext/rmnet_shs.ko \
	$(T2Q_MODULES)/datarmnet-ext/rmnet_aps.ko \
	$(T2Q_MODULES)/datarmnet-ext/rmnet_sch.ko \
	$(T2Q_MODULES)/bt-kernel/btpower.ko \
	$(T2Q_MODULES)/bt-kernel/radio-i2c-rtc6226-qca.ko \
	$(T2Q_MODULES)/bt-kernel/bt_fm_slim.ko \
	$(T2Q_MODULES)/graphics-kernel/msm_kgsl.ko \
	$(T2Q_MODULES)/touch-drivers/nt36xxx-i2c.ko \
	$(T2Q_MODULES)/touch-drivers/qts.ko \
	$(T2Q_MODULES)/touch-drivers/focaltech_fts.ko \
	$(T2Q_MODULES)/securemsm-kernel/qseecom_dlkm.ko \
	$(T2Q_MODULES)/securemsm-kernel/smcinvoke_dlkm.ko \
	$(T2Q_MODULES)/securemsm-kernel/tz_log_dlkm.ko \
	$(T2Q_MODULES)/securemsm-kernel/hdcp_qseecom_dlkm.ko \
	$(T2Q_MODULES)/securemsm-kernel/qrng_dlkm.ko \
	$(T2Q_MODULES)/securemsm-kernel/qcrypto-msm_dlkm.ko \
	$(T2Q_MODULES)/securemsm-kernel/qcedev-mod_dlkm.ko \
	$(T2Q_MODULES)/securemsm-kernel/qce50_dlkm.ko \
	$(T2Q_MODULES)/securemsm-kernel/smmu_proxy_dlkm.ko \
	$(T2Q_MODULES)/mmrm-driver/msm-mmrm.ko \
	$(T2Q_MODULES)/mm-drivers/msm_ext_display.ko \
	$(T2Q_MODULES)/mm-drivers/sync_fence.ko \
	$(T2Q_MODULES)/dsp-kernel/frpc-adsprpc.ko

# Optional modules (present in SDK board support, disabled/unused on t2q or
# gated by product config; keep in staging for future enablement).
T2Q_OPTIONAL_MODULES := \
	$(T2Q_MODULES)/dataipa/ipatestm.ko \
	$(T2Q_MODULES)/video-driver/video.ko \
	$(T2Q_MODULES)/mm-sys-kernel/ubwcp.ko \
	$(T2Q_MODULES)/spu-kernel/spcom.ko \
	$(T2Q_MODULES)/spu-kernel/spss_utils.ko \
	$(T2Q_MODULES)/synx-kernel/synx-driver.ko \
	$(T2Q_MODULES)/synx-kernel/ipclite.ko \
	$(T2Q_MODULES)/mm-drivers/msm_hw_fence.ko \
	$(T2Q_MODULES)/securemsm-kernel/tmecom-intf_dlkm.ko \
	$(T2Q_MODULES)/bt-kernel/spi_cnss_proto.ko

# Samsung sec_input modules staged in touch-drivers/sec_input (opt-in until
# Samsung main-kernel helpers sec_class/sec_debug/sec_param are ported).
T2Q_SAMSUNG_TOUCH_MODULES := \
	$(T2Q_MODULES)/touch-drivers/sec_cmd.ko \
	$(T2Q_MODULES)/touch-drivers/sec_common_fn.ko \
	$(T2Q_MODULES)/touch-drivers/sec_tsp_log.ko \
	$(T2Q_MODULES)/touch-drivers/sec_tclm_v2.ko \
	$(T2Q_MODULES)/touch-drivers/sec_secure_touch.ko \
	$(T2Q_MODULES)/touch-drivers/sec_tsp_dumpkey.ko \
	$(T2Q_MODULES)/touch-drivers/slsi_ts.ko

# Samsung 5.4 modules.load entries that are NOT part of techpack/vendor qcom
# modules and must be ported with the Samsung main kernel (drivers/*):
#   sec_audio_sysfs.ko, snd-soc-cirrus-amp.ko, snd-soc-cs35l41-i2c.ko,
#   snd-soc-wm-adsp.ko, bcm4361.ko, bluesleep.ko, fingerprint.ko,
#   fingerprint_sysfs.ko, qbt2000_spidev.ko, input_booster_lkm.ko,
#   hid-aksys.ko, nfc_sec.ko, snvm.ko, uwb.ko, ssg-iosched.ko,
#   blk-sec-stats.ko, llcc_perfmon.ko
# Mainline/GKI modules also in 5.4 modules.load (tuner / USB net):
#   aqc111, cdc_eem, cdc_ncm, rtl8150, e4000, fc0011/12/13, fc2580,
#   it913x, m88rs6000t, max2165, mc44s803, msi001, mt2060/63/20xx/2131/2266,
#   mxl301rf, mxl5005s, mxl5007t, qm1d1b0004, qm1d1c0042, qt1010, r820t,
#   si2157, tda18212/18/50, tda9887, tea5761/67, tua9001, tuner-simple,
#   tuner-types, tuner-xc2028, xc4000, xc5000

# ---------------------------------------------------------------------------
# Module build config (lahaina/yupik target)
# ---------------------------------------------------------------------------
# audio-kernel:        config/lahainaauto.conf + lahainautoconf.h (Kbuild
#                      selects it for CONFIG_ARCH_YUPIK); build/lahaina.bzl
#                      lists 31 modules/config_options.
# camera-kernel:       config/lahaina.mk (created: copy of qcm6490-camera.mk),
#                      lahaina_defconfig / lahaina_consolidate_defconfig /
#                      lahaina_perf_defconfig (SPECTRA_ISP/ICP/JPEG/LRME/SENSOR);
#                      dependency.mk pulls mmrm-driver/config/waipiommrm.conf.
# display-drivers:     config/gki_lahainadisp.conf (base) +
#                      config/lahainasamsungdisp.conf (opt-in Samsung/T2Q).
# video-driver:        config/yupik_video.conf (CONFIG_MSM_VIDC_YUPIK=y);
#                      target lahaina maps to yupik/iris2 in video_modules.bzl.
# dataipa:             config/dataipa_GKI.conf + dataipa.h (+
#                      dataipa_GKI_consolidate.conf in consolidate;
#                      dataipa_vendor.h for vendor build).
# datarmnet/ext:       Kconfig only; no .conf.
# bt-kernel:           CONFIG_MSM_BT_POWER/CONFIG_BTFM_SLIM/
#                      CONFIG_I2C_RTC6226_QCA via Kbuild options.
# graphics-kernel:     config/lahaina_consolidate_gpuconf (legacy Kbuild
#                      selected for YUPIK/LAHAINA) / lahaina_perf_gpuconf;
#                      build/kgsl_defs.bzl builds lahaina_*_gpuconf.
# touch-drivers:       config/gki_lahainatouch.conf (base) +
#                      config/lahainasamsungtouch.conf (opt-in Samsung).
# securemsm-kernel:    config/sec-kernel_defconfig.conf +
#                      qseecom/smcinvoke/qrng/smmu_proxy .conf; build/lahaina.bzl
#                      has extra_options CONFIG_QCOM_SI_CORE_TEST,
#                      CONFIG_QCOM_SMCINVOKE, CONFIG_QSEECOM_COMPAT,
#                      CONFIG_QCOM_SI_CORE.
# mmrm-driver:         config/waipiommrm.conf (CONFIG_MSM_MMRM=y).
# mm-drivers:          CONFIG_MSM_EXT_DISPLAY + CONFIG_QCOM_SPEC_SYNC for
#                      lahaina (sync_fence), no msm_hw_fence.
# dsp-kernel:          config/*dsp.conf (CONFIG_QCOM_FASTRPC=m).
# spu/synx/mm-sys:     CONFIG_QCOM_SPSS/CONFIG_QCOM_SYNC/etc; not enabled by
#                      lahaina612 board makefiles (SYNX/SPU overrides false).

# ---------------------------------------------------------------------------
# Inter-module dependencies (build/runtime ordering)
# ---------------------------------------------------------------------------
# mmrm-driver       -> none (soc-repo headers)
# mm-drivers        -> none (sync_fence, msm_ext_display)
# securemsm-kernel  -> soc-repo qcom-scm; smcinvoke autoloads qseecom
# audio-kernel      -> mm-drivers/msm_ext_display (hdmi_dlkm)
# camera-kernel     -> mmrm-driver (msm-mmrm) [dependency.mk]; smcinvoke/
#                      smmu_proxy on pineapple only, not lahaina
# display-drivers   -> mm-drivers headers; mmrm-driver; securemsm hdcp
# video-driver      -> mmrm-driver; mm-drivers headers
# graphics-kernel   -> securemsm smcinvoke_dlkm; mm-drivers hw_fence headers
# bt-kernel         -> audio-kernel (swr_dlkm, audio_headers) for bt_fm_slim;
#                      smcinvoke if CONFIG_BT_HW_SECURE_DISABLE
# datarmnet         -> dataipa (ipam) + datarmnet-ext/mem (rmnet_mem)
# datarmnet-ext     -> datarmnet (rmnet_core), dataipa, mem
# dataipa           -> datarmnet-ext/mem (rmnet_mem)
# synx-kernel       -> mm-drivers/hw_fence (if CONFIG_QTI_HW_FENCE)
# touch/sec_input   -> Samsung main-kernel sec_class/sec_debug/sec_param/
#                      sec_common exports (not yet in 6.12 tree)
