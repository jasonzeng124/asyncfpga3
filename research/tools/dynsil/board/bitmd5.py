#!/usr/bin/env python3
"""bitmd5.py FILE.bit -- md5 of a Xilinx .bit file from its sync word (AA 99 55 66) on: the configuration data
itself. The header before it carries the build date (xc7frames2bit), so two builds of the same route differ there
and nowhere else. Prints "<md5>  <bytes hashed>  <file>"; exit 1 if there is no sync word."""
import hashlib
import sys

SYNC = bytes.fromhex("AA995566")


def main():
    b = open(sys.argv[1], "rb").read()
    i = b.find(SYNC)
    if i < 0:
        print("bitmd5: no sync word in %s" % sys.argv[1])
        return 1
    print("%s  %d  %s" % (hashlib.md5(b[i:]).hexdigest(), len(b) - i, sys.argv[1]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
