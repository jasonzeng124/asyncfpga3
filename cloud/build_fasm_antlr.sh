#!/usr/bin/env bash
# build_fasm_antlr.sh WORKDIR OUTDIR [FASM_SRC] -- prjxray's fasm package WITH its antlr C++ parser, into OUTDIR/fasm.
# fasm2frames (every bitstream) parses the FASM with fasm.parser: the antlr parser when it is built, else the textX
# fallback, which is 6x slower and gives the same frames (helper fasm 2026-12-23: 8 routes, frames cmp-identical;
# PROGRAM 2026-12-22 23:16 item 5). fasm's setup.py generates the parser with its bundled antlr-4.9.3 jar, whose C++ does
# not compile against the image's 4.10 runtime (libantlr4-runtime-dev 4.10), and ParseFasm.cpp uses antlrcpp::Any::as<T>(),
# which 4.10 replaced by std::any; setup.py then prints "Failed to build ANTLR parser" and exits 0. Here: the matching
# 4.10 tool jar (maven central, sha1 checked) and cloud/fasm-antlr410.patch (visit(x).as<std::string>() ->
# std::any_cast<std::string>(visit(x)), four places), shared runtime. The Python files are fasm's own, unchanged.
# FASM_SRC: fasm's source (default $TC/openxc7-src/prjxray/third_party/fasm). Exit 1, OUTDIR untouched, unless the
# package built imports with fasm.parser.available == ['antlr', 'textx'].
set -euo pipefail
W=$1; OUTD=$2; TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; S=${3:-$TC/openxc7-src/prjxray/third_party/fasm}
HERE=$(cd "$(dirname "$0")" && pwd)
JAR_URL=https://repo1.maven.org/maven2/org/antlr/antlr4/4.10/antlr4-4.10-complete.jar
JAR_SHA1=17d52cd1303774de6e8fdab84e326a028875712e
rm -rf "$W"; mkdir -p "$W/src/third_party/antlr4/runtime/Cpp" "$W/src/third_party/antlr4_lib"
( cd "$S" && cp -r setup.py README.md fasm src update_version.py pyproject.toml setup.cfg MANIFEST.in LICENSE requirements.txt "$W/src/" )
cp -r "$S/third_party/googletest" "$W/src/third_party/"; cp -r "$S/third_party/antlr4/runtime/Cpp/cmake" "$W/src/third_party/antlr4/runtime/Cpp/"
find "$W/src/fasm" -name __pycache__ -prune -exec rm -rf {} +
curl -sfL -o "$W/antlr-4.10-complete.jar" "$JAR_URL" || { echo "build_fasm_antlr: cannot fetch $JAR_URL"; exit 1; }
[ "$(sha1sum < "$W/antlr-4.10-complete.jar" | cut -c1-40)" = "$JAR_SHA1" ] || { echo "build_fasm_antlr: jar sha1 is not $JAR_SHA1"; exit 1; }
cp "$W/antlr-4.10-complete.jar" "$W/src/third_party/antlr4_lib/"
sed -i 's/antlr-4\.9\.3-complete\.jar/antlr-4.10-complete.jar/' "$W/src/src/CMakeLists.txt"
grep -q 'antlr-4.10-complete.jar' "$W/src/src/CMakeLists.txt" || { echo "build_fasm_antlr: CMakeLists.txt names no 4.10 jar"; exit 1; }
( cd "$W/src/src" && patch -p0 --no-backup-if-mismatch < "$HERE/fasm-antlr410.patch" > /dev/null )
( cd "$W/src" && CMAKE_BUILD_PARALLEL_LEVEL=${JOBS:-2} python3 setup.py build --antlr-runtime=shared ) > "$W/build.log" 2>&1 \
  || { echo "build_fasm_antlr: setup.py build failed (see $W/build.log)"; exit 1; }
grep -q "Failed to build ANTLR parser" "$W/build.log" && { echo "build_fasm_antlr: the antlr parser did not build (see $W/build.log)"; exit 1; }
B=$(ls -d "$W"/src/build/lib.*/fasm)
( cd / && PYTHONPATH="$(dirname "$B")" python3 -c 'import fasm.parser as p; assert p.available == ["antlr", "textx"], p.available' ) \
  || { echo "build_fasm_antlr: the built package does not load its antlr parser"; exit 1; }
mkdir -p "$OUTD"; rm -rf "$OUTD/fasm.new"; cp -r "$B" "$OUTD/fasm.new"
rm -rf "$OUTD/fasm"; mv "$OUTD/fasm.new" "$OUTD/fasm"; python3 -m compileall -q "$OUTD/fasm"
echo "fasm parsers: $(cd / && PYTHONPATH="$OUTD" python3 -c 'import fasm.parser as p; print(p.available)')"
