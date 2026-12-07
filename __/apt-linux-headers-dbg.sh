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
