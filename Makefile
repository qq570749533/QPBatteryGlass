TARGET = iphone:clang:16.5:16.5
ARCHS = arm64e
FINALPACKAGE = 1

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = QPBatteryGlass
QPBatteryGlass_FILES = QPBatteryGlass.m
QPBatteryGlass_CFLAGS = -fno-objc-arc -fno-stack-protector -Wno-deprecated-declarations -Os
QPBatteryGlass_LDFLAGS = -install_name @loader_path/.jbroot/Library/MobileSubstrate/DynamicLibraries/QPBatteryGlass.dylib -dead_strip -Wl,-no_data_const

include $(THEOS)/makefiles/tweak.mk
