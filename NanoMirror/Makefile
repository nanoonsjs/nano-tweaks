TARGET := iphone:clang:latest:15.0
ARCHS = arm64 arm64e
THEOS_PACKAGE_SCHEME ?= rootless
THEOS_PLATFORM_DEB_COMPRESSION_TYPE = xz

include $(THEOS)/makefiles/common.mk

TOOL_NAME = nanomirrord
nanomirrord_FILES = main.m
nanomirrord_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -Wno-error -Wno-unused-function
nanomirrord_FRAMEWORKS = Foundation UIKit CoreGraphics CoreMedia CoreVideo VideoToolbox IOSurface IOKit QuartzCore ImageIO Security
nanomirrord_CODESIGN_FLAGS = -Sentitlements.plist
nanomirrord_INSTALL_PATH = /usr/libexec

include $(THEOS_MAKE_PATH)/tool.mk

# The LaunchDaemon points at wherever the package puts the daemon (/var/jb on rootless).
internal-stage::
	$(ECHO_NOTHING)mkdir -p "$(THEOS_STAGING_DIR)$(THEOS_PACKAGE_INSTALL_PREFIX)/Library/LaunchDaemons"$(ECHO_END)
	$(ECHO_NOTHING)sed "s#@PREFIX@#$(THEOS_PACKAGE_INSTALL_PREFIX)#g" launchd.plist > "$(THEOS_STAGING_DIR)$(THEOS_PACKAGE_INSTALL_PREFIX)/Library/LaunchDaemons/com.nano.nanomirror.plist"$(ECHO_END)
