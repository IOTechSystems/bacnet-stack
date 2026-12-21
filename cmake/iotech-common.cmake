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

# send by the routing table rather than only through the BACnet/IP
# interface, as the 1.3 library did, so that devices reached through another
# interface (another network, a container bridge) can be read
set(BACNET_IP_BIND_TO_DEVICE OFF CACHE BOOL "")

# bind the BACnet/IP socket to any address, as the 1.3 library did, so that a
# packet sent through another interface has that interface's source address,
# and the device it is sent to can reply
set(BACNET_IP_BIND_ANY_ADDRESS ON CACHE BOOL "")

# no diagnostic printing to stderr from the library
set(BACNET_PRINT_ENABLED "0" CACHE STRING "")
