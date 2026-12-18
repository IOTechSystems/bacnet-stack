# IOTech build of the BACnet/IP library for the XRT BACnet device service.
# Use as an initial cache: cmake -C cmake/iotech-bacnet-ip.cmake ...
#
# The device service compiles against the installed headers with only
# BACDL_BIP defined, so these settings keep every header-visible option
# at its header default: one datalink, no routing, no segmentation.

set(BACDL_BIP ON CACHE BOOL "")
set(BACDL_BIP6 OFF CACHE BOOL "")
set(BACDL_MSTP OFF CACHE BOOL "")
set(BACDL_ZIGBEE OFF CACHE BOOL "")
set(BACDL_BSC OFF CACHE BOOL "")
set(BACDL_ETHERNET OFF CACHE BOOL "")
set(BACDL_ARCNET OFF CACHE BOOL "")

include(${CMAKE_CURRENT_LIST_DIR}/iotech-common.cmake)

set(BACNET_STACK_OUTPUT_NAME "bacnet-ip" CACHE STRING "")
