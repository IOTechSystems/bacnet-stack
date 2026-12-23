# IOTech BACnet simulator build of the library, BACnet MS/TP datalink.
# Use as an initial cache of the simulator's own CMake project:
#   cmake -C <bacnet-stack>/cmake/iotech-sim-mstp.cmake \
#     -DBACNET_STACK_DIR=<bacnet-stack> <bacnet-sim>

set(BACDL_MSTP ON CACHE BOOL "")
set(BACDL_BIP OFF CACHE BOOL "")
set(BACDL_BIP6 OFF CACHE BOOL "")
set(BACDL_ZIGBEE OFF CACHE BOOL "")
set(BACDL_BSC OFF CACHE BOOL "")
set(BACDL_ETHERNET OFF CACHE BOOL "")
set(BACDL_ARCNET OFF CACHE BOOL "")

include(${CMAKE_CURRENT_LIST_DIR}/iotech-sim-common.cmake)
