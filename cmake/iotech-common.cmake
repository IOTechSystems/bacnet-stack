# Settings shared by the IOTech builds of the library: see
# iotech-bacnet-ip.cmake and iotech-bacnet-mstp.cmake.

# library only
set(BACNET_STACK_BUILD_APPS OFF CACHE BOOL "")

# no gateway: one Device object, and datalink_get_my_address() is the
# datalink's own (BAC_ROUTING changes both in the installed headers)
set(BAC_ROUTING OFF CACHE BOOL "")

# the device service does not segment; MAX_ASDU in bacdef.h follows this
set(BACNET_SEGMENTATION_ENABLED OFF CACHE BOOL "")

# server features the device service does not use
set(BACNET_BACKUP_RESTORE OFF CACHE BOOL "")
set(INTRINSIC_REPORTING OFF CACHE BOOL "")

# no diagnostic printing to stderr from the library
set(BACNET_PRINT_ENABLED "0" CACHE STRING "")
