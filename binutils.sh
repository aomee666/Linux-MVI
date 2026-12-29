#!/bin/sh
set -e
export MVI=$HOME/MVI-Linux
export ROOTFS=$MVI/rootfs
export TOOLS=$MVI/tools
export TARGET=x86_64-mvi-linux-gnu
export PATH=$TOOLS/bin:$PATH

cd $MVI/src
rm -rf binutils-2.43 build-binutils
tar xf binutils-2.43.tar.xz
mkdir build-binutils
cd build-binutils

../binutils-2.43/configure \
  --prefix=$TOOLS \
  --target=$TARGET \
  --with-sysroot=$ROOTFS \
  --disable-nls \
  --disable-werror

make -j$(nproc)
make install

echo "binutils done"
$TARGET-ld --version | head -n1