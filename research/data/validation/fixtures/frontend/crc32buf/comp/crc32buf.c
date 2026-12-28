//===- crc32buf.c - MiBench CRC32 crc_32.c: crc32buf() -------------*- C -*-===//
//
// VALIDATION KERNEL (research/data/validation/README.md row 18; research/data/validation/port.md). Held out: no flow
// decision has measured it; ported as written, nothing tuned.
// ORIGINAL: MiBench (github.com/embecosm/mibench 0f3cbcf6b3d5) telecomm/CRC32/crc_32.c, crc32buf() with UPDC32
// (crc.h) and the table crc_32_tab it reads (Copyright (C) 1986 Gary S. Brown; +++Date last modified: 05-Jul-1997).
// CHANGES (only what bdc/frontend.sh or the bench needs; loop, constants, operators and types as written unless
// stated):
//   1. The pointer walk is an array with an index: char *buf -> char buf[CRC32BUF_N] (CRC32BUF_N = 256, a size
//      chosen here: the frontend and the bench need one), `++buf` -> `++i` with a new `size_t i = 0;`, `*buf` ->
//      `buf[i]`.
//   2. The global table it reads, crc_32_tab, is its third argument (UNS_32_BITS crc_32_tab[256]); UPDC32 reads it
//      by name, unchanged.
//   3. UNS_32_BITS is unsigned int, not DWORD (unsigned long, 64 bits here): the bench refuses a memory of 64-bit
//      elements (cells/hw/gen_bench.py: "elements wider than 32 bits are not supported"). Every entry is < 2^32, so
//      every value UPDC32 computes is unchanged.
//   4. size_t len -> unsigned long len (the same type on this target): as written the frontend's
//      translate-llvm-to-std types the size_t argument i32 against its i64 uses ("'arith.cmpi' op requires all
//      operands to have the same type").
//   5. The result (DWORD, 64 bits here) is returned xor-folded to 32 bits as kernels/fold64 does: `return ~oldcrc32;`
//      -> `return (int)(~oldcrc32 ^ (~oldcrc32 >> 32));`, return type DWORD -> int. (~oldcrc32's upper half is all
//      ones, so this is the CRC's complement: "The quick brown fox jumps over the lazy dog" gives beb05cc6.)
//   6. #include <stdio.h> / "crc.h" -> crc32buf.h, which has BYTE and DWORD (sniptype.h), UPDC32 (crc.h) and
//      UNS_32_BITS; crc32file(), updateCRC32() and the original main dropped.
//   7. main() is Dynamatic's test form (CALL_KERNEL); it makes the table with the bitwise algorithm the original's
//      note 1 mentions (checked equal to the original's table), because translate-llvm-to-std translates every
//      global of the file. vec.hex carries the original table verbatim in every call.
// SHAPE: a counted loop (len trips) whose loop-carried crc indexes a 256-entry table: a load in the critical cycle.
// INPUT RANGE (the C is defined): 0 <= len <= CRC32BUF_N (buf's elements are read 0 .. len - 1); any buf bytes.
//
//===----------------------------------------------------------------------===//
#include "crc32buf.h"
#include "dynamatic/Integration.h"

/* Copyright (C) 1986 Gary S. Brown.  You may use this program, or
   code or tables extracted from it, as desired without restriction.*/

int crc32buf(char buf[CRC32BUF_N], unsigned long len, UNS_32_BITS crc_32_tab[256])
{
      register DWORD oldcrc32;
      size_t i = 0;

      oldcrc32 = 0xFFFFFFFF;

      for ( ; len; --len, ++i)
      {
            oldcrc32 = UPDC32(buf[i], oldcrc32);
      }

      return (int)(~oldcrc32 ^ (~oldcrc32 >> 32));
      
}

int main(void) {
  /* main's data only (the bench passes its own): crc_32_tab is the original's table (CRC polynomial 0xedb88320),
     generated here as the original's note 1 says it can be ("eight shift/xor operations"), because the frontend's
     translate-llvm-to-std translates every global of the file (a table initializer would be one). */
  UNS_32_BITS crc_32_tab[256];
  char buf[CRC32BUF_N];
  unsigned long len = 43;
  for (int n = 0; n < 256; n++) {
    UNS_32_BITS c = (UNS_32_BITS)n;
    for (int k = 0; k < 8; k++)
      c = (c & 1) ? (0xedb88320UL ^ (c >> 1)) : (c >> 1);
    crc_32_tab[n] = c;
  }
  for (int i = 0; i < CRC32BUF_N; i++)
    buf[i] = (char)(i * 7 + 1);
  CALL_KERNEL(crc32buf, buf, len, crc_32_tab);
  return 0;
}
