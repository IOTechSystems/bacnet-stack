# Settings shared by the IOTech BACnet simulator builds of the library: see
# iotech-sim-ip.cmake and iotech-sim-mstp.cmake. The simulator (the
# bacnet-sim repository) adds this tree with add_subdirectory() and links the
# static library, so the compile definitions below apply to its code too.

# library only, linked statically into the simulator
set(BACNET_STACK_BUILD_APPS OFF CACHE BOOL "")
set(BUILD_SHARED_LIBS OFF CACHE BOOL "")

# one Device object
set(BAC_ROUTING OFF CACHE BOOL "")

# the simulator raises alarms and events through Notification Class objects
set(INTRINSIC_REPORTING ON CACHE BOOL "")

# as the device service's library: send by the routing table, from the
# address of the interface a packet leaves through
set(BACNET_IP_BIND_TO_DEVICE OFF CACHE BOOL "")
set(BACNET_IP_BIND_ANY_ADDRESS ON CACHE BOOL "")

# the simulator's console output includes the stack's diagnostics
set(BACNET_PRINT_ENABLED "1" CACHE STRING "")

# - BACFILE: File objects, served from files on the simulator's file system
# - BACNET_TIME_MASTER: the Device object's time-synchronization properties
# - MAX_COV_SUBSCRIPTIONS: COV subscriptions the simulator accepts (128 by
#   default; the 1.2 simulator took 25000)
# - BACNET_OBJECT_*_VALUE_COMMANDABLE: Analog, Binary and Multi-state Value
#   objects with a priority array, as the 1.2 simulator's
set(CMAKE_C_FLAGS
    "-DBACFILE -DBACNET_TIME_MASTER -DMAX_COV_SUBSCRIPTIONS=25000 \
-DBACNET_OBJECT_ANALOG_VALUE_COMMANDABLE \
-DBACNET_OBJECT_BINARY_VALUE_COMMANDABLE \
-DBACNET_OBJECT_MULTISTATE_VALUE_COMMANDABLE"
    CACHE STRING "")
