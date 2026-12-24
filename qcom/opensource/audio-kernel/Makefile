override M := $(CURDIR)
AUDIO_ROOT := $(CURDIR)

KBUILD_EXTRA_SYMBOLS += $(abspath $(CURDIR)/../mm-drivers/Module.symvers)
export KBUILD_EXTRA_SYMBOLS
KBUILD_OPTIONS += AUDIO_ROOT=$(AUDIO_ROOT) MODNAME=audio_dlkm KCFLAGS="-Wno-error -Wno-array-bounds"

all:
	$(MAKE) -C $(KERNEL_SRC) M=$(M) modules $(KBUILD_OPTIONS)

modules:
	$(MAKE) -C $(KERNEL_SRC) M=$(M) modules $(KBUILD_OPTIONS)

clean:
	$(MAKE) -C $(KERNEL_SRC) M=$(M) clean

modules_install:
	$(MAKE) INSTALL_MOD_STRIP=1 -C $(KERNEL_SRC) M=$(M) modules_install $(KBUILD_OPTIONS)

%:
	$(MAKE) -C $(KERNEL_SRC) M=$(M) $@ $(KBUILD_OPTIONS)

