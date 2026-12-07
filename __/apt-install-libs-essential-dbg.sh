#!/bin/bash
sudo apt -oDebug::pkgAcquire::Worker=1 update \
&& if \
[[ $(uname -m) == "aarch64" ]] \
; then \
sudo apt -oDebug::pkgAcquire::Worker=1 -y install \
linux-headers-arm64 \
linux-image-arm64 \
; fi \
&& if \
[[ $(uname -m) == "x86_64" ]] \
; then \
sudo apt -oDebug::pkgAcquire::Worker=1 -y install \
linux-headers-amd64 \
linux-image-amd64 \
; fi \
&& echo popularity-contest popularity-contest/participate boolean true | \
sudo debconf-set-selections \
&& sudo apt -oDebug::pkgAcquire::Worker=1 -y install \
popularity-contest \
&& sudo apt -oDebug::pkgAcquire::Worker=1 -y install \
--no-install-recommends \
ksmtuned \
&& sudo apt -oDebug::pkgAcquire::Worker=1 -y install \
apt -oDebug::pkgAcquire::Worker=1-transport-https \
autoconf \
autoconf-archive \
automake \
autotools-dev \
binutils \
binutils-dev \
binutils-gold \
bison \
bpftool \
bpftune \
build-essential \
ccache \
clang \
cmake \
cpio \
dctrl-tools \
debian-goodies \
dialog \
dkms \
dpkg-dev \
furo \
g++ \
gcc \
gettext \
golang \
gpgv \
graphviz \
htop \
ktls-utils \
lbzip2 \
libaio-dev \
libarchive-dev \
libargon2-dev \
libatomic-ops-dev \
libbison-dev \
libboost-dev \
libbpf-dev \
libbpf-tools \
libbpfcc-dev \
libbrotli-dev \
libbsd-dev \
libbz2-dev \
libcap-dev \
libcap-ng-dev \
libcurl4-openssl-dev \
libdeflate-dev \
libedit-dev \
libev-dev \
libevent-dev \
libexpat1-dev \
libfl-dev \
libgcrypt20-dev \
libgeoip-dev \
libicu-dev \
libjansson-dev \
libjemalloc-dev \
libjson-c-dev \
libkrb5-dev \
libldap-dev \
liblua5.4-dev \
liblz4-dev \
libmaxminddb-dev \
libmemcached-dev \
libmemcached-tools \
libncurses-dev \
libnet1-dev \
libonig-dev \
libpcap-dev \
libpcre2-dev \
libproc2-dev \
libprotobuf-dev \
libpsl-dev \
libsasl2-dev \
libsasl2-modules-gssapi-mit \
libsnappy-dev \
libsodium-dev \
libsqlite3-dev \
libssh-dev \
libssl-dev \
libsystemd-dev \
libtirpc-dev \
libtool \
libudev-dev \
libudns-dev \
libuv1-dev \
libxslt1-dev \
libyaml-dev \
libzip-dev \
libzstd-dev \
llvm \
locate \
lrzip \
lz4 \
make \
moreutils \
multitail \
musl \
ncdu \
net-tools \
ninja-build \
p7zip \
patch \
pbzip2 \
pigz \
pixz \
pkg-config \
plzip \
python3-docutils \
python3-sphinx \
rdap \
re2c \
scons \
swig \
tuned \
unzip \
uuid-dev \
whois \
xfsprogs \
xxd \
zip \
zlib1g-dev \
zstd \
&& dpkg -l linux-{image,headers}-* | \
awk '/^ii/{print $2}' | \
grep -E '[0-9]+\.[0-9]+\.[0-9]+' | \
grep -v "$(uname -r | \
cut -d- -f-2)" | \
xargs sudo apt -oDebug::pkgAcquire::Worker=1 -y purge \
&& sudo apt -oDebug::pkgAcquire::Worker=1 -y dist-upgrade \
&& sudo apt -oDebug::pkgAcquire::Worker=1 -y clean \
&& sudo apt -oDebug::pkgAcquire::Worker=1 -y autoclean \
&& sudo apt -oDebug::pkgAcquire::Worker=1 -y autoremove \
--purge \
&& echo 'Done.'
