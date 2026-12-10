TARGET := iphone:clang:latest:15.0
# arm64e: iPhone XS and newer; arm64: iPhone 8 / X (A11).
ARCHS = arm64 arm64e
# Rootless by default; CI also makes a rootful deb.
THEOS_PACKAGE_SCHEME ?= rootless
THEOS_PLATFORM_DEB_COMPRESSION_TYPE = xz

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = Control26
Control26_FILES = Tweak.x
Control26_FRAMEWORKS = UIKit QuartzCore AVKit AVFoundation MediaPlayer
C26_VER := $(shell grep '^Version:' control | cut -d' ' -f2)
Control26_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -Wno-error -DC26_VERSION=\"$(C26_VER)\"

include $(THEOS_MAKE_PATH)/tweak.mk
