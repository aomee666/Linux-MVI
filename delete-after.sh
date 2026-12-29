#!/bin/sh
set -e
export MVI=$HOME/MVI-Linux
export ROOTFS=$MVI/rootfs
export TOOLS=$MVI/tools
export TARGET=x86_64-mvi-linux-gnu
export PATH=$TOOLS/bin:$PATH

mkdir -p $ROOTFS/usr/bin $ROOTFS/usr/lib $ROOTFS/usr/sbin
mkdir -p $ROOTFS/etc $ROOTFS/var $ROOTFS/proc $ROOTFS/sys
mkdir -p $ROOTFS/dev $ROOTFS/run $ROOTFS/tmp $ROOTFS/root $ROOTFS/home

ln -sfn usr/bin $ROOTFS/bin
ln -sfn usr/lib $ROOTFS/lib
ln -sfn usr/sbin $ROOTFS/sbin
ln -sfn lib $ROOTFS/lib64

echo "mvi" > $ROOTFS/etc/hostname
printf 'NAME="MVI Linux"\nVERSION="0.99"\nID=mvi\n' > $ROOTFS/etc/os-release

echo "rootfs skeleton done: $ROOTFS"