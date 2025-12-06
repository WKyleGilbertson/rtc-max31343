# Path to your kernel dev tree (same as blinky ISR)
KER := /home/beagle/lab/kernel/devtree
MODULE_DIR := $(shell pwd)

EXTRA_CFLAGS += -Wno-incompatible-pointer-types

# Module name
obj-m += rtc-max31343.o

# Optional metadata
GIT_CI := $(shell git -C $(PWD) rev-parse HEAD)
BUILD_TIMESTAMP := $(shell date -u +"%Y-%m-%dT%H:%M:%SZ")

ccflags-y += -DGIT_CI=\"$(GIT_CI)\"
ccflags-y += -DBUILD_TIMESTAMP=\"$(BUILD_TIMESTAMP)\"
ccflags-y += -DCONFIG_RTC_DRV_MAX313XX_USER_RAM=y

all:
	@echo "Using kernel dev tree: $(KER)"
	@echo "Building with Git hash: $(GIT_CI)"
	@echo "Build timestamp: $(BUILD_TIMESTAMP)"
	$(MAKE) -C $(KER) M=$(MODULE_DIR) modules

clean:
	$(MAKE) -C $(KER) M=$(MODULE_DIR) clean

install:
	# Install into the currently running kernel's module directory
	$(MAKE) -C $(KER) M=$(MODULE_DIR) INSTALL_MOD_PATH=$(INSTALL_ROOT) modules_install
	depmod -A