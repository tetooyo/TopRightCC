TARGET = iphone:clang:10.3:9.0
ARCHS = armv7
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = TopRightCC
TopRightCC_FILES = Tweak.xm
TopRightCC_FRAMEWORKS = UIKit
TopRightCC_LDFLAGS = -Wl,-U,_objc_msgSend_stret

include $(THEOS_MAKE_PATH)/tweak.mk
