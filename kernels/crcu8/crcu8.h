#ifndef CRCU8_CRCU8_H
#define CRCU8_CRCU8_H
/* CoreMark posix/core_portme.h's typedefs */
typedef unsigned short ee_u16;
typedef unsigned char  ee_u8;
typedef ee_u8 in_int_t;
typedef ee_u16 out_int_t;
/// CoreMark crcu8(): the 16-bit CRC (polynomial 0x4002 form) of crc updated with the 8 bits of newval. Any input.
ee_u16 crcu8(ee_u8 newval, ee_u16 crc);
#endif
