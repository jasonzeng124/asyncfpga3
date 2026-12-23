#!/usr/bin/env bash
# build_dynopt_cbc.sh SRC BUILD [JOBS] -- a CBC-enabled dynamatic-opt (and Dynamatic's cf-level frequency profiler,
# exp-frequency-profiler) built OUT OF TREE from Dynamatic's own source, at the commit whose buffer-placement code
# the cluster's ~/dynamatic/build/bin/dynamatic-opt was built from (c312dff3, 2026-08-10: the last commit before
# the binary's date, 2026-08-12; lib/Transforms/BufferPlacement last changed 2026-07-01, so every commit from then
# to 2026-08-13 has the same pass). The repo's vendored dynamatic/ is not touched.
#   SRC:  where the sources go (Dynamatic c312dff3 + its llvm-project submodule b06546b8, sparse: llvm, mlir,
#         cmake, third-party, clang/include/clang-c)
#   BUILD: the unified build directory (Dynamatic's DYNAMATIC_BUILD_LLVM=ON, LLVM EXCLUDE_FROM_ALL), only the two
#         targets dynamatic-opt and exp-frequency-profiler are built
# Changes to Dynamatic's build files (in the copy; the C++ is Dynamatic's, unchanged):
#   * LLVM_ENABLE_PROJECTS mlir only (no clang / polly: dynamatic-opt does not use them), no include(AddClang);
#   * tools/: only dynamatic-opt; experimental/tools/: only frequency-profiler; lib/Transforms/LLVMIR (Polly) dropped;
#   * DynamaticTransforms' libclang (FuncSetArgNames, clang-c) linked to the cluster build's own libclang.so.18git;
#   * CBC: Dynamatic's FetchContent of Cbc 2.10.12's static release, pointed at the same tarball already unpacked
#     (FETCHCONTENT_SOURCE_DIR_CBC); the solver runs that cbc binary (CbcSolver: LP file -> `cbc ... solve solu`).
set -euo pipefail
SRC=$1; B=$2; J=${3:-2}
mkdir -p "$SRC" "$B"; SRC=$(cd "$SRC" && pwd); B=$(cd "$B" && pwd)
DYNC=c312dff3; LLVMC=b06546b8f001a888f346b38b9f3ae0da11efbff2
CBCTGZ_URL="https://github.com/coin-or/Cbc/releases/download/releases%2F2.10.12/Cbc-releases.2.10.12-x86_64-ubuntu22-gcc1140-static.tar.gz"
CBCSHA=eeffce2fc061170a8d8741b228cbf2af4bcb3d09a7d1a86004b44087e433424f
LIBCLANG=${LIBCLANG:-$HOME/dynamatic/build/lib/libclang.so.18git}
NINJA=${NINJA:-$(command -v ninja || echo "$HOME/.local/bin/ninja")}
# sources
if [ ! -d "$SRC/dynamatic/.git" ]; then
  git clone -q --filter=blob:none --no-checkout https://github.com/EPFL-LAP/dynamatic.git "$SRC/dynamatic"
  git -C "$SRC/dynamatic" checkout -q $DYNC
fi
[ "$(git -C "$SRC/dynamatic" rev-parse --short=8 HEAD)" = $DYNC ] || { echo "dynamatic not at $DYNC"; exit 1; }
if [ ! -d "$SRC/llvm/.git" ]; then
  mkdir -p "$SRC/llvm"; cd "$SRC/llvm"; git init -q; git remote add origin https://github.com/EPFL-LAP/llvm-project.git
  git sparse-checkout set --no-cone '/llvm/' '/mlir/' '/cmake/' '/third-party/' '/clang/include/clang-c/' \
     '!/llvm/test/' '!/mlir/test/' '!/llvm/unittests/' '!/mlir/unittests/'
  git fetch -q --depth 1 --filter=blob:none origin $LLVMC; git checkout -q FETCH_HEAD
fi
[ "$(git -C "$SRC/llvm" rev-parse HEAD)" = $LLVMC ] || { echo "llvm not at $LLVMC"; exit 1; }
[ "$(git -C "$SRC/dynamatic" ls-tree HEAD llvm-project | awk '{print $3}')" = $LLVMC ] || { echo "submodule pin differs"; exit 1; }
if [ ! -x "$SRC/cbc/bin/cbc" ]; then
  mkdir -p "$SRC/cbc_dl" "$SRC/cbc"; curl -sL -o "$SRC/cbc_dl/cbc.tar.gz" "$CBCTGZ_URL"
  echo "$CBCSHA  $SRC/cbc_dl/cbc.tar.gz" | sha256sum -c -; tar -xzf "$SRC/cbc_dl/cbc.tar.gz" -C "$SRC/cbc"
fi
# build-file changes (idempotent: from git's own copy each time)
D=$SRC/dynamatic; cd "$D"
git checkout -q -- CMakeLists.txt tools/CMakeLists.txt experimental/tools/CMakeLists.txt lib/Transforms/CMakeLists.txt
{ [ -L "$D/llvm-project" ] || rm -rf "$D/llvm-project"; }; ln -sfn ../llvm "$D/llvm-project"; [ -f "$D/llvm-project/llvm/CMakeLists.txt" ] || { echo "llvm-project link broken"; exit 1; }
sed -i 's/set(LLVM_ENABLE_PROJECTS "mlir;clang;polly" CACHE STRING "" FORCE)/set(LLVM_ENABLE_PROJECTS "mlir" CACHE STRING "" FORCE)/; s/^include(AddClang)/# include(AddClang)  [dynbuf: no clang]/' CMakeLists.txt
grep -q 'LLVM_ENABLE_PROJECTS "mlir" CACHE' CMakeLists.txt || { echo "CMakeLists patch 1 failed"; exit 1; }
printf 'add_subdirectory(dynamatic-opt)\n' > tools/CMakeLists.txt
printf 'add_subdirectory(frequency-profiler)\n' > experimental/tools/CMakeLists.txt
sed -i 's|^add_subdirectory(LLVMIR)|# add_subdirectory(LLVMIR)  [dynbuf: Polly]|' lib/Transforms/CMakeLists.txt
# test/ (lit: needs clang, export-rtl, ...) and unittests/ (googletest) are not built: check-dynamatic is a dummy;
# libclang is an IMPORTED target on the cluster build's libclang.so.18git (the same llvm fork)
python3 - "$LIBCLANG" <<'PY'
import sys
p = "CMakeLists.txt"; s = open(p).read()
a = "add_subdirectory(${DYNAMATIC_SOURCE_DIR}/test)"
b = "add_subdirectory(${DYNAMATIC_SOURCE_DIR}/unittests)"
assert a in s and b in s, "test / unittests lines not found"
s = s.replace(a, "add_custom_target(check-dynamatic)  # [dynbuf: no lit tests; test/lib passes linked]\n"
              "add_subdirectory(${DYNAMATIC_SOURCE_DIR}/test/lib ${CMAKE_BINARY_DIR}/test/lib)\n"
              "add_library(libclang SHARED IMPORTED GLOBAL)\n"
              "set_target_properties(libclang PROPERTIES IMPORTED_LOCATION %s)" % sys.argv[1])
s = s.replace(b, "# " + b + "  [dynbuf: no unit tests]")
open(p, "w").write(s)
PY
git diff --stat | cat
git diff > "$B/dynbuf_buildfiles.diff"
cd "$B"
if [ ! -f build.ninja ]; then
  cmake -G Ninja "$D" -DCMAKE_MAKE_PROGRAM="$NINJA" \
    -DDYNAMATIC_BUILD_LLVM=ON -DLLVM_ENABLE_RTTI=ON -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_ASSERTIONS=OFF \
    -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DLLVM_USE_LINKER=gold \
    -DLLVM_INCLUDE_TESTS=OFF -DLLVM_INCLUDE_BENCHMARKS=OFF -DLLVM_INCLUDE_EXAMPLES=OFF -DMLIR_INCLUDE_TESTS=OFF \
    -DDYNAMATIC_ENABLE_CBC=ON -DFETCHCONTENT_SOURCE_DIR_CBC="$SRC/cbc" > "$B/cmake.log" 2>&1 \
    || { echo "cmake FAILED"; tail -30 "$B/cmake.log"; exit 1; }
fi
"$NINJA" -j "$J" dynamatic-opt exp-frequency-profiler
ls -la "$B/bin/dynamatic-opt" "$B/bin/exp-frequency-profiler"
