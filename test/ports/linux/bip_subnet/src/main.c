/**
 * @file
 * @brief Tests for BACnet/IP subnet prefix caching on Linux
 * @copyright SPDX-License-Identifier: MIT
 */
#include <string.h>
#include <unistd.h>
#include <arpa/inet.h>
#include <netinet/in.h>
#include <sys/socket.h>
#include <zephyr/ztest.h>
#include <bacnet/datalink/bip.h>

/* UDP port for the receive status test, away from the BACnet default */
#define TEST_BIP_PORT 47999

static void test_prefix_defaults_to_zero(void)
{
    bip_cleanup();
    zassert_equal(
        bip_get_subnet_prefix(), 0, "Prefix should be zero by default");
}

static void test_prefix_roundtrip(void)
{
    bip_cleanup();
    zassert_true(bip_set_subnet_prefix(24), NULL);
    zassert_equal(bip_get_subnet_prefix(), 24, NULL);

    zassert_true(bip_set_subnet_prefix(16), NULL);
    zassert_equal(bip_get_subnet_prefix(), 16, NULL);
}

static void test_prefix_invalid_values(void)
{
    bip_cleanup();
    zassert_false(bip_set_subnet_prefix(0), NULL);
    zassert_false(bip_set_subnet_prefix(33), NULL);
    zassert_equal(bip_get_subnet_prefix(), 0, NULL);
}

static void test_prefix_all_bits_set(void)
{
    bip_cleanup();
    zassert_true(bip_set_subnet_prefix(32), NULL);
    zassert_equal(bip_get_subnet_prefix(), 32, NULL);
}

static void send_to_bip_port(const uint8_t *data, size_t data_len)
{
    struct sockaddr_in dest = { 0 };
    int sock;
    ssize_t sent;

    sock = socket(AF_INET, SOCK_DGRAM, IPPROTO_UDP);
    zassert_true(sock >= 0, NULL);
    dest.sin_family = AF_INET;
    dest.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
    dest.sin_port = htons(TEST_BIP_PORT);
    sent =
        sendto(sock, data, data_len, 0, (struct sockaddr *)&dest, sizeof(dest));
    zassert_equal(sent, (ssize_t)data_len, NULL);
    close(sock);
}

/**
 * @brief bip_receive_status() tells why bip_receive() returned no NPDU
 */
static void test_receive_status(void)
{
    /* Original-Unicast-NPDU with an empty NPDU: the stub BVLC handler
       consumes it, so no NPDU is returned, but it is a BACnet message */
    const uint8_t bvlc_message[] = { 0x81, 0x0A, 0x00, 0x04 };
    const uint8_t not_bacnet[] = { 'h', 'e', 'l', 'l', 'o' };
    BACNET_ADDRESS src = { 0 };
    uint8_t npdu[64];

    bip_cleanup();
    zassert_equal(bip_receive(&src, npdu, sizeof(npdu), 0), 0, NULL);
    zassert_equal(bip_receive_status(), DL_UNINIT, NULL);

    bip_set_port(TEST_BIP_PORT);
    zassert_true(bip_init("lo"), NULL);
    zassert_equal(bip_receive(&src, npdu, sizeof(npdu), 10), 0, NULL);
    zassert_equal(bip_receive_status(), DL_SEL_TIMEOUT, NULL);

    send_to_bip_port(not_bacnet, sizeof(not_bacnet));
    zassert_equal(bip_receive(&src, npdu, sizeof(npdu), 1000), 0, NULL);
    zassert_equal(bip_receive_status(), DL_RCV_NOTBACNET, NULL);

    send_to_bip_port(bvlc_message, sizeof(bvlc_message));
    zassert_equal(bip_receive(&src, npdu, sizeof(npdu), 1000), 0, NULL);
    zassert_equal(bip_receive_status(), DL_OK, NULL);

    bip_cleanup();
    zassert_equal(bip_receive(&src, npdu, sizeof(npdu), 0), 0, NULL);
    zassert_equal(bip_receive_status(), DL_UNINIT, NULL);
}

void test_main(void)
{
    ztest_test_suite(
        bip_subnet_test, ztest_unit_test(test_prefix_defaults_to_zero),
        ztest_unit_test(test_prefix_roundtrip),
        ztest_unit_test(test_prefix_invalid_values),
        ztest_unit_test(test_prefix_all_bits_set),
        ztest_unit_test(test_receive_status));
    ztest_run_test_suite(bip_subnet_test);
}
