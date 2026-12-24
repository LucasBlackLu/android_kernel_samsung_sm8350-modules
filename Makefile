# SPDX-License-Identifier: GPL-2.0-only
#
# Build the CLO 6.12 LAHAINA vendor modules used by Samsung SM8350
# (Galaxy S21 / S21+ / S21 Ultra: o1q / t2q / p3q).
# This is the single external module entry point consumed by
# vendor/lineage/build/tasks/kernel.mk (TARGET_KERNEL_EXT_MODULES := .).

KERNEL_SRC ?= /lib/modules/$(shell uname -r)/build

OPEN := $(CURDIR)/qcom/opensource
SYMS = "$$(find $(CURDIR) -name Module.symvers -printf '%p ' 2>/dev/null)"

KCFLAGS ?= -Wno-error -Wno-array-bounds -Wno-missing-prototypes -Wno-unused-function
export KCFLAGS

.PHONY: all modules modules_install

all: modules

# Kernel Kbuild helpers. Keep absolute M= paths because the kernel uses a
# separate output directory (O=...).
define kbuild-modules
	$(MAKE) -C $(KERNEL_SRC) M=$(1) O=$(O) KBUILD_EXTRA_SYMBOLS=$(SYMS) $(2) modules
endef

define kbuild-install
	$(MAKE) -C $(KERNEL_SRC) M=$(1) O=$(O) KBUILD_EXTRA_SYMBOLS=$(SYMS) DEPMOD=/bin/true $(2) modules_install
endef

define module-make
	$(MAKE) -C $(1) M=$(1) KERNEL_SRC=$(KERNEL_SRC) O=$(O) KBUILD_EXTRA_SYMBOLS=$(SYMS) DEPMOD=/bin/true $(2) $(3)
endef

# Dependencies are built first so that later modules can pick up their
# Module.symvers through KBUILD_EXTRA_SYMBOLS.
modules:
	+$(call module-make,$(OPEN)/mmrm-driver,KBUILD_OPTIONS="MMRM_ROOT=$(OPEN)/mmrm-driver",modules)
	+$(call module-make,$(OPEN)/mm-drivers,,modules)
	+$(call kbuild-modules,$(OPEN)/mm-drivers/sync_fence,SYNC_FENCE_ROOT=$(OPEN)/mm-drivers/ CONFIG_QCOM_SPEC_SYNC=y)
	+$(call module-make,$(OPEN)/securemsm-kernel,KBUILD_OPTIONS="SSG_MODULE_ROOT=$(OPEN)/securemsm-kernel CONFIG_DISABLE_TEST_MODULES=y",modules)
	+$(call module-make,$(OPEN)/graphics-kernel,KBUILD_OPTIONS="KGSL_PATH=$(OPEN)/graphics-kernel",modules)
	+$(call module-make,$(OPEN)/display-drivers,KBUILD_OPTIONS="DISPLAY_ROOT=$(OPEN)/display-drivers DISPLAY_SAMSUNG=y",modules)
	+ln -sfn $(OPEN)/video-driver/driver $(OPEN)/video-driver/msm_video/driver; \
	$(call kbuild-modules,$(OPEN)/video-driver/msm_video,VIDEO_ROOT=$(OPEN)/video-driver); \
	rc=$$?; rm -f $(OPEN)/video-driver/msm_video/driver; exit $$rc
	+$(call module-make,$(OPEN)/camera-kernel,KBUILD_OPTIONS="CAMERA_KERNEL_ROOT=$(OPEN)/camera-kernel KERNEL_ROOT=$(KERNEL_SRC) MODNAME=camera",modules)
	+$(call module-make,$(OPEN)/audio-kernel,,modules)
	+$(call module-make,$(OPEN)/bt-kernel,KBUILD_OPTIONS="BT_ROOT=$(OPEN)/bt-kernel/ CONFIG_MSM_BT_POWER=m CONFIG_BTFM_SLIM=m CONFIG_I2C_RTC6226_QCA=m",modules)
	+$(call module-make,$(OPEN)/dsp-kernel,KBUILD_OPTIONS="DSP_ROOT=$(OPEN)/dsp-kernel",modules)
	+$(call kbuild-modules,$(OPEN)/dataipa/drivers/platform/msm,KBUILD_DTC_INCLUDE=$(OPEN)/dataipa/drivers/platform/msm KP_MODULE_ROOT=$(OPEN)/dataipa/drivers/platform/msm CONFIG_IPA3=m)
	+$(call kbuild-modules,$(OPEN)/datarmnet/core)
	+$(call kbuild-modules,$(OPEN)/datarmnet-ext/mem,CONFIG_RMNET_MEM=m)
	+$(call kbuild-modules,$(OPEN)/datarmnet-ext/offload,CONFIG_RMNET_OFFLOAD=m RMNET_CORE_INC_DIR=$(OPEN)/datarmnet/core)
	+$(call kbuild-modules,$(OPEN)/datarmnet-ext/perf,CONFIG_RMNET_PERF=m RMNET_CORE_INC_DIR=$(OPEN)/datarmnet/core)
	+$(call kbuild-modules,$(OPEN)/datarmnet-ext/perf_tether,CONFIG_RMNET_PERF_TETHER=m RMNET_CORE_INC_DIR=$(OPEN)/datarmnet/core)
	+$(call kbuild-modules,$(OPEN)/datarmnet-ext/sch,CONFIG_RMNET_SCH=m)
	+$(call kbuild-modules,$(OPEN)/datarmnet-ext/shs,RMNET_CORE_INC_DIR=$(OPEN)/datarmnet/core)
	+$(call kbuild-modules,$(OPEN)/datarmnet-ext/wlan,CONFIG_RMNET_WLAN=m RMNET_CORE_INC_DIR=$(OPEN)/datarmnet/core)
	+$(call kbuild-modules,$(OPEN)/datarmnet-ext/aps,CONFIG_RMNET_APS=m RMNET_CORE_INC_DIR=$(OPEN)/datarmnet/core)
	+$(call module-make,$(OPEN)/touch-drivers,KBUILD_OPTIONS="TOUCH_ROOT=$(OPEN)/touch-drivers MODNAME=touch_dlkm CONFIG_MSM_TOUCH=m",modules)

modules_install:
	+$(call module-make,$(OPEN)/mmrm-driver,KBUILD_OPTIONS="MMRM_ROOT=$(OPEN)/mmrm-driver",modules_install)
	+$(call module-make,$(OPEN)/mm-drivers,,modules_install)
	+$(call kbuild-install,$(OPEN)/mm-drivers/sync_fence,SYNC_FENCE_ROOT=$(OPEN)/mm-drivers/ CONFIG_QCOM_SPEC_SYNC=y)
	+$(call module-make,$(OPEN)/securemsm-kernel,KBUILD_OPTIONS="SSG_MODULE_ROOT=$(OPEN)/securemsm-kernel CONFIG_DISABLE_TEST_MODULES=y",modules_install)
	+$(call module-make,$(OPEN)/graphics-kernel,KBUILD_OPTIONS="KGSL_PATH=$(OPEN)/graphics-kernel",modules_install)
	+$(call module-make,$(OPEN)/display-drivers,KBUILD_OPTIONS="DISPLAY_ROOT=$(OPEN)/display-drivers DISPLAY_SAMSUNG=y",modules_install)
	+$(call kbuild-install,$(OPEN)/video-driver/msm_video,VIDEO_ROOT=$(OPEN)/video-driver)
	+$(call module-make,$(OPEN)/camera-kernel,KBUILD_OPTIONS="CAMERA_KERNEL_ROOT=$(OPEN)/camera-kernel KERNEL_ROOT=$(KERNEL_SRC) MODNAME=camera",modules_install)
	+$(call module-make,$(OPEN)/audio-kernel,,modules_install)
	+$(call module-make,$(OPEN)/bt-kernel,KBUILD_OPTIONS="BT_ROOT=$(OPEN)/bt-kernel/ CONFIG_MSM_BT_POWER=m CONFIG_BTFM_SLIM=m CONFIG_I2C_RTC6226_QCA=m",modules_install)
	+$(call module-make,$(OPEN)/dsp-kernel,KBUILD_OPTIONS="DSP_ROOT=$(OPEN)/dsp-kernel",modules_install)
	+$(call kbuild-install,$(OPEN)/dataipa/drivers/platform/msm,KBUILD_DTC_INCLUDE=$(OPEN)/dataipa/drivers/platform/msm KP_MODULE_ROOT=$(OPEN)/dataipa/drivers/platform/msm CONFIG_IPA3=m)
	+$(call kbuild-install,$(OPEN)/datarmnet/core)
	+$(call kbuild-install,$(OPEN)/datarmnet-ext/mem,CONFIG_RMNET_MEM=m)
	+$(call kbuild-install,$(OPEN)/datarmnet-ext/offload,CONFIG_RMNET_OFFLOAD=m RMNET_CORE_INC_DIR=$(OPEN)/datarmnet/core)
	+$(call kbuild-install,$(OPEN)/datarmnet-ext/perf,CONFIG_RMNET_PERF=m RMNET_CORE_INC_DIR=$(OPEN)/datarmnet/core)
	+$(call kbuild-install,$(OPEN)/datarmnet-ext/perf_tether,CONFIG_RMNET_PERF_TETHER=m RMNET_CORE_INC_DIR=$(OPEN)/datarmnet/core)
	+$(call kbuild-install,$(OPEN)/datarmnet-ext/sch,CONFIG_RMNET_SCH=m)
	+$(call kbuild-install,$(OPEN)/datarmnet-ext/shs,RMNET_CORE_INC_DIR=$(OPEN)/datarmnet/core)
	+$(call kbuild-install,$(OPEN)/datarmnet-ext/wlan,CONFIG_RMNET_WLAN=m RMNET_CORE_INC_DIR=$(OPEN)/datarmnet/core)
	+$(call kbuild-install,$(OPEN)/datarmnet-ext/aps,CONFIG_RMNET_APS=m RMNET_CORE_INC_DIR=$(OPEN)/datarmnet/core)
	+$(call module-make,$(OPEN)/touch-drivers,KBUILD_OPTIONS="TOUCH_ROOT=$(OPEN)/touch-drivers MODNAME=touch_dlkm CONFIG_MSM_TOUCH=m",modules_install)
