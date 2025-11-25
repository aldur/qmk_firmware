# MCU
MCU = cortex-m0plus
ARMV = 6
USE_FPU = no
MCU_FAMILY = HT32
MCU_SERIES = HT32F523xx
MCU_LDSCRIPT = HT32F52352_ANNEPRO2_C18
MCU_STARTUP = ht32f523xx

BOARD = ANNEPRO2_C18

# Bootloader selection
BOOTLOADER = custom
PROGRAM_CMD = annepro2_tools --boot $(BUILD_DIR)/$(TARGET).bin

# Anne Pro 2
SRC = \
	annepro2_ble.c \
	ap2_led.c \
	protocol.c \
	rgb_driver.c \

# Required for overrides
KEY_OVERRIDE_ENABLE = yes

# Required for  🌐︎ key.
# WARNING:
# This frees up one more endpoint, but it can prevent the keyboard working in
# some BIOSes, as they do not implement Boot Keyboard protocol switching.
# https://docs.qmk.fm/config_options
KEYBOARD_SHARED_EP = yes
