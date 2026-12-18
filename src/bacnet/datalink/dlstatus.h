/**
 * @file
 * @brief Status of the last datalink receive, for diagnostics
 * @copyright SPDX-License-Identifier: MIT
 * @ingroup DataLink
 */
#ifndef BACNET_DATALINK_DLSTATUS_H
#define BACNET_DATALINK_DLSTATUS_H

/**
 * Why the last call to a datalink receive function returned what it did.
 * A receive function returns zero bytes both when nothing arrived in time
 * and when something went wrong, so its status tells an application which.
 */
typedef enum {
    /* a PDU was received, or a datalink message was handled */
    DL_OK = 0,
    /* the datalink is not initialized */
    DL_UNINIT,
    /* nothing was received before the timeout */
    DL_SEL_TIMEOUT,
    /* waiting for data failed: see errno */
    DL_SEL_ERROR,
    /* reading the data failed: see errno */
    DL_RCV_ERROR,
    /* data was ready but there was none to read */
    DL_RCV_NODATA,
    /* the data received was not a BACnet message */
    DL_RCV_NOTBACNET,
    /* the PDU received was too long for the buffer, and was dropped */
    DL_RCV_TOOLONG
} dl_rc;

#endif
