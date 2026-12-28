#ifndef CRC32BUF_CRC32BUF_H
#define CRC32BUF_CRC32BUF_H
#include <stddef.h>
/* the original sniptype.h's types and crc.h's UPDC32 */
typedef unsigned char  BYTE;
typedef unsigned long  DWORD;
#define UPDC32(octet,crc) (crc_32_tab[((crc)^((BYTE)octet)) & 0xff] ^ ((crc) >> 8))
#define CRC32BUF_N 256
typedef char in_int_t;

/* Need an unsigned type capable of holding 32 bits; */

/* was: typedef DWORD UNS_32_BITS; (64 bits here: the bench moves one 32-bit word per memory element) */
typedef unsigned int UNS_32_BITS;

/// MiBench crc32buf(): the CRC-32 (ANSI X3.66) of buf[0 .. len - 1], ~crc as a DWORD, xor-folded to 32 bits.
/// Defined for 0 <= len <= CRC32BUF_N.
int crc32buf(char buf[CRC32BUF_N], unsigned long len, UNS_32_BITS crc_32_tab[256]);
#endif
