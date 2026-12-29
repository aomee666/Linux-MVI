#!/bin/sh
set -e
export MVI=$HOME/MVI-Linux
mkdir -p $MVI/src $MVI/rootfs $MVI/tools
cd $MVI/src

wget -c https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.12.tar.xz
wget -c https://ftp.gnu.org/gnu/glibc/glibc-2.40.tar.xz
wget -c https://ftp.gnu.org/gnu/binutils/binutils-2.43.tar.xz
wget -c https://ftp.gnu.org/gnu/gcc/gcc-14.2.0/gcc-14.2.0.tar.xz
wget -c https://ftp.gnu.org/gnu/bash/bash-5.2.tar.gz
wget -c https://ftp.gnu.org/gnu/coreutils/coreutils-9.5.tar.xz
wget -c https://ftp.gnu.org/gnu/make/make-4.4.1.tar.gz
wget -c https://ftp.gnu.org/gnu/tar/tar-1.35.tar.xz
wget -c https://github.com/tukaani-project/xz/releases/download/v5.6.3/xz-5.6.3.tar.xz
wget -c https://ftp.gnu.org/gnu/wget/wget-1.24.5.tar.gz
wget -c https://curl.se/download/curl-8.11.0.tar.xz
wget -c https://www.nano-editor.org/dist/v8/nano-8.2.tar.xz
wget -c https://github.com/OpenRC/openrc/archive/refs/tags/0.55.1.tar.gz
wget -c https://www.kernel.org/pub/linux/utils/util-linux/v2.40/util-linux-2.40.2.tar.xz
wget -c https://mirrors.edge.kernel.org/pub/linux/kernel/people/tytso/e2fsprogs/v1.47.1/e2fsprogs-1.47.1.tar.gz

echo done
ls -lh