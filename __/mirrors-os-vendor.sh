#!/bin/bash
if \
[[ $(awk -F= '$1=="ID" { print $2 ;}' /etc/os-release) = "debian" ]] \
; then \
curl -s https://www.debian.org/mirror/list-full | \
grep 'ftp.*debian\.org</tt>' | \
sed 's/Site: <tt>//;s/<\/tt><br>//' | \
uniq | \
sort \
2>&1 | sudo tee \
/etc/mirrors-os-vendor \
> /dev/null \
&& sudo chown \
root:sudo \
/etc/mirrors-os-vendor \
&& sudo chmod \
644 \
/etc/mirrors-os-vendor \
&& echo -e $(cat /etc/mirrors-os-vendor | wc -l) 'vendor mirrors in `/etc/mirrors-os-vendor`:.' \
&& cat /etc/mirrors-os-vendor \
; fi
