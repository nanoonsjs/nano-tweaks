TARGET := iphone:clang:latest:15.0
ARCHS = arm64 arm64e
THEOS_PACKAGE_SCHEME ?= rootless
THEOS_PLATFORM_DEB_COMPRESSION_TYPE = xz

include $(THEOS)/makefiles/common.mk

# SpringBoard side: takes the screenshot when asked
TWEAK_NAME = NanoShot
NanoShot_FILES = Tweak.x
NanoShot_FRAMEWORKS = UIKit
NanoShot_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -Wno-error

# command line: `nanoshot` asks SpringBoard and waits for the file
TOOL_NAME = nanoshot
nanoshot_FILES = nanoshot.m
nanoshot_CFLAGS = -fobjc-arc -Wno-error
nanoshot_INSTALL_PATH = /usr/bin

include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/tool.mk
