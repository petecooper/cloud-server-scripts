#!/bin/bash
dpkg -l linux-{image,headers}-* | \
awk '/^ii/{print $2}' | \
grep -E '[0-9]+\.[0-9]+\.[0-9]+' | \
grep -v "$(uname -r | cut -d- -f-2)" | \
xargs sudo apt -y purge \
&& sudo apt -y autoclean \
&& sudo apt -y clean \
&& sudo apt -y autoremove --purge \
&& if \
[[ $(uname -m) == "aarch64" ]] \
; then \
sudo apt -y install \
linux-headers-arm64 \
linux-image-arm64 \
; fi \
&& if \
[[ $(uname -m) == "x86_64" ]] \
; then \
sudo apt -y install \
linux-headers-amd64 \
linux-image-amd64 \
; fi \
&& sudo apt -y autoclean \
&& sudo apt -y clean \
&& sudo apt -y autoremove --purge
