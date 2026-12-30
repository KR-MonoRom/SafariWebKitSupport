TARGET := iphone:clang:latest:14.0
ARCHS := arm64 arm64e
INSTALL_TARGET_PROCESSES = MobileSafari com.apple.WebKit.WebContent

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = SafariWebKitSupport

SafariWebKitSupport_FILES = Tweak.x
SafariWebKitSupport_CFLAGS = -fobjc-arc
SafariWebKitSupport_FRAMEWORKS = UIKit WebKit Foundation

include $(THEOS_MAKE_PATH)/tweak.mk
