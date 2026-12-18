# IOTech build of the BACnet MS/TP library for the XRT BACnet device service.
# Use as an initial cache: cmake -C cmake/iotech-bacnet-mstp.cmake ...
#
# The device service compiles against the installed headers with only
# BACDL_MSTP defined, so these settings keep every header-visible option
# at its header default: one datalink, no routing, no segmentation.

set(BACDL_MSTP ON CACHE BOOL "")
set(BACDL_BIP OFF CACHE BOOL "")
set(BACDL_BIP6 OFF CACHE BOOL "")
set(BACDL_ZIGBEE OFF CACHE BOOL "")
set(BACDL_BSC OFF CACHE BOOL "")
set(BACDL_ETHERNET OFF CACHE BOOL "")
set(BACDL_ARCNET OFF CACHE BOOL "")

include(${CMAKE_CURRENT_LIST_DIR}/iotech-common.cmake)

set(BACNET_STACK_OUTPUT_NAME "bacnet-mstp" CACHE STRING "")
