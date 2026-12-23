#!/usr/bin/env bash
# build_fasm410.sh WORKDIR OUTDIR -- prjxray's fasm package WITH its antlr C++ parser, built against the image's ANTLR
# 4.10 C++ runtime (libantlr4-runtime 4.10, /usr/lib/x86_64-linux-gnu) by the matching ANTLR 4.10 tool jar.
# Helper fasm, 2026-12-23 (PROGRAM 2026-12-22 23:16 item 5). Why the image has only the textX parser: fasm's setup.py
# generates the parser with third_party/antlr4_lib/antlr-4.9.3-complete.jar; 4.9.3-generated C++ does not compile
# against the 4.10 runtime, and ParseFasm.cpp uses antlrcpp::Any::as<T>(), which 4.10 replaced by std::any -- setup.py
# then prints "falling back on slower textX parser" and exits 0 (cloud/setup-toolchain.sh hid it with >/dev/null).
# Two changes, nothing else: the 4.10 jar (maven central, sha1 17d52cd1303774de6e8fdab84e326a028875712e), and
# ParseFasm.cpp's four visit(x).as<std::string>() -> std::any_cast<std::string>(visit(x)) (ParseFasm_antlr410.patch).
# The Python files are the image's own ($TC/openxc7-src/prjxray/third_party/fasm/fasm == $TC/openxc7/lib/python/fasm).
# OUTDIR/fasm is the package (libparse_fasm.so + antlr_to_tuple.cpython-312-x86_64-linux-gnu.so + tags.py added).
# Refuses (exit 1) unless the built package imports with fasm.parser.available == ['antlr', 'textx'].
set -euo pipefail
W=$1; OUTD=$2; TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; HERE=$(cd "$(dirname "$0")" && pwd)
S=$TC/openxc7-src/prjxray/third_party/fasm
JAR_URL=https://repo1.maven.org/maven2/org/antlr/antlr4/4.10/antlr4-4.10-complete.jar
JAR_SHA1=17d52cd1303774de6e8fdab84e326a028875712e
rm -rf "$W"; mkdir -p "$W/src/third_party/antlr4/runtime/Cpp" "$W/src/third_party/antlr4_lib" "$W/jar"
( cd "$S" && cp -r setup.py README.md fasm src update_version.py pyproject.toml setup.cfg MANIFEST.in LICENSE requirements.txt "$W/src/" )
cp -r "$S/third_party/googletest" "$W/src/third_party/"; cp -r "$S/third_party/antlr4/runtime/Cpp/cmake" "$W/src/third_party/antlr4/runtime/Cpp/"
find "$W/src/fasm" -name __pycache__ -prune -exec rm -rf {} +
[ -f "$HERE/antlr-4.10-complete.jar" ] && cp "$HERE/antlr-4.10-complete.jar" "$W/jar/" || curl -s -o "$W/jar/antlr-4.10-complete.jar" "$JAR_URL"
[ "$(sha1sum < "$W/jar/antlr-4.10-complete.jar" | cut -c1-40)" = "$JAR_SHA1" ] || { echo "build_fasm410: jar sha1 is not $JAR_SHA1"; exit 1; }
cp "$W/jar/antlr-4.10-complete.jar" "$W/src/third_party/antlr4_lib/"
sed -i 's/antlr-4\.9\.3-complete\.jar/antlr-4.10-complete.jar/' "$W/src/src/CMakeLists.txt"
grep -q 'antlr-4.10-complete.jar' "$W/src/src/CMakeLists.txt" || { echo "build_fasm410: CMakeLists.txt not pointed at the 4.10 jar"; exit 1; }
( cd "$W/src/src" && patch -p0 --no-backup-if-mismatch < "$HERE/ParseFasm_antlr410.patch" )
( cd "$W/src" && CMAKE_BUILD_PARALLEL_LEVEL=${JOBS:-2} TMPDIR=${TMPDIR:-/tmp} python3 setup.py build --antlr-runtime=shared ) > "$W/build.log" 2>&1
grep -q "Failed to build ANTLR parser" "$W/build.log" && { echo "build_fasm410: the antlr parser did not build (see $W/build.log)"; exit 1; }
B=$(ls -d "$W"/src/build/lib.*/fasm); mkdir -p "$OUTD"; rm -rf "$OUTD/fasm"; cp -r "$B" "$OUTD/fasm"
python3 -m compileall -q "$OUTD/fasm"
( cd /tmp && PYTHONPATH="$OUTD" python3 -c 'import fasm.parser as p; assert p.available == ["antlr", "textx"], p.available; print("fasm parsers:", p.available)' ) \
  || { echo "build_fasm410: the built package does not load its antlr parser"; exit 1; }
