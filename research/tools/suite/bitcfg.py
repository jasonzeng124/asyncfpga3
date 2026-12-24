#!/usr/bin/env python3
"""bitcfg.py -- the identity of a shipped bitstream, and its packing for the trip farm -> git -> board.

A .bit file's md5 is NOT the identity of its bits: xc7frames2bit's header carries the frames file's path (field 'a') and
the date and time it ran (fields 'c', 'd'), so two rebuilds of the same route give different file md5s (board items 74
and 75, collatz_s1: sdf 1fbb40b9 and trimmed fasm b2c0e2e5 both times, bit 07be2240 vs 48a0fb87). The identity used
here, BITCFG, is the md5 of the configuration payload (field 'e': every byte the FPGA is sent), with the header parsed
field by field and its length checked against the file, so a truncated or padded file is refused, not hashed.

  bitcfg.py md5 FILE              print "BITCFG=<32 hex> bytes=<payload bytes> part=<field b>"; FILE is a .bit, a .bit.xz
                                  or a .bit.xz.b64 (by its name); exit 1 when FILE is not a well-formed bitstream
  bitcfg.py check FILE MD5        exit 0 only when FILE's BITCFG is MD5 (a prefix of >= 8 hex digits is accepted);
                                  prints one line either way
  bitcfg.py pack BIT OUT          OUT = xz -9e of BIT (.bit.xz), or base64 of that (76-column lines) when OUT ends in
                                  .b64 (the farm returns text only, research/cluster/README.md); then unpacks OUT again
                                  and checks its BITCFG equals BIT's; prints "BITCFG=... xz=<bytes> out=<bytes>"
  bitcfg.py unpack IN OUT         IN (.bit.xz or .bit.xz.b64) -> OUT (.bit.xz when OUT ends in .xz, else the .bit)

Only the Python standard library (lzma, base64, hashlib): runs on the farm, the research node and the board's desk alike.
"""
import base64
import hashlib
import lzma
import sys



def load(path):
    """the raw .bit bytes of FILE (.bit / .bit.xz / .bit.xz.b64 by name)"""
    data = open(path, "rb").read()
    if path.endswith(".b64"):
        data = base64.b64decode(b"".join(data.split()), validate=True)
        return lzma.decompress(data)
    if path.endswith(".xz"):
        return lzma.decompress(data)
    return data


def parse(b):
    """(fields, payload) of a Xilinx .bit: a 2-byte length + 9-byte magic, 2-byte 0x0001, then keyed fields 'a'..'d'
    (1-byte key, 2-byte length, value) and 'e' (1-byte key, 4-byte length, the configuration payload to the end)"""
    if len(b) < 16 or b[0:2] != b"\x00\x09":
        raise ValueError("not a .bit (no 0x0009 header length)")
    i = 2 + 9
    if b[i:i + 2] != b"\x00\x01":
        raise ValueError("not a .bit (no 0x0001 after the magic)")
    i += 2
    fields = {}
    while True:
        if i >= len(b):
            raise ValueError("header ends before field 'e'")
        key = chr(b[i]); i += 1
        if key == "e":
            n = int.from_bytes(b[i:i + 4], "big"); i += 4
            payload = b[i:]
            if len(payload) != n:
                raise ValueError("field 'e' says %d payload bytes, the file has %d (truncated or padded)" % (n, len(payload)))
            if b"\xaa\x99\x55\x66" not in payload[:256]:
                raise ValueError("no sync word 0xAA995566 at the payload's start")
            return fields, payload
        if key not in "abcd":
            raise ValueError("unexpected header field %r" % key)
        n = int.from_bytes(b[i:i + 2], "big"); i += 2
        fields[key] = b[i:i + n].rstrip(b"\x00").decode("ascii", "replace"); i += n


def cfg(path):
    f, p = parse(load(path))
    return hashlib.md5(p).hexdigest(), len(p), f.get("b", "?")


def main(a):
    if len(a) >= 2 and a[0] == "md5":
        try:
            m, n, part = cfg(a[1])
        except Exception as e:  # noqa: BLE001 -- any decode / parse error is a refusal with its reason
            print("bitcfg: %s: REFUSED (%s)" % (a[1], e)); return 1
        print("BITCFG=%s bytes=%d part=%s" % (m, n, part)); return 0
    if len(a) >= 3 and a[0] == "check":
        want = a[2].lower()
        if len(want) < 8:
            print("bitcfg: want >= 8 hex digits, got %r" % want); return 2
        try:
            m, n, part = cfg(a[1])
        except Exception as e:  # noqa: BLE001
            print("bitcfg: %s: REFUSED (%s)" % (a[1], e)); return 1
        if not m.startswith(want):
            print("bitcfg: %s: REFUSED (BITCFG %s, not the spec's %s)" % (a[1], m, want)); return 1
        print("bitcfg: %s: BITCFG %s OK (%d bytes, %s)" % (a[1], m, n, part)); return 0
    if len(a) >= 3 and a[0] == "pack":
        raw = open(a[1], "rb").read()
        m0 = hashlib.md5(parse(raw)[1]).hexdigest()
        xz = lzma.compress(raw, preset=9 | lzma.PRESET_EXTREME, check=lzma.CHECK_CRC64)
        out = base64.encodebytes(xz) if a[2].endswith(".b64") else xz
        open(a[2], "wb").write(out)
        m1, _, _ = cfg(a[2])
        if m1 != m0:
            print("bitcfg: pack %s: the packed file's BITCFG %s is not the input's %s" % (a[1], m1, m0)); return 1
        print("BITCFG=%s xz=%d out=%d" % (m0, len(xz), len(out))); return 0
    if len(a) >= 3 and a[0] == "unpack":
        data = open(a[1], "rb").read()
        if a[1].endswith(".b64"):
            data = base64.b64decode(b"".join(data.split()), validate=True)
        if not a[2].endswith(".xz"):
            data = lzma.decompress(data)
        open(a[2], "wb").write(data); return 0
    print(__doc__); return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
