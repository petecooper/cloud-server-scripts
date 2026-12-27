#!/bin/bash
curl -s https://www.debian.org/mirror/list-full | \
grep 'ftp.*debian\.org</tt>' | \
sed 's/Site: <tt>//;s/<\/tt><br>//' \
2>&1 | sudo tee \
/etc/mirrors-os-vendor \
> /dev/null \
&& sudo chown \
root:sudo \
/etc/mirrors-os-vendor \
&& sudo chmod \
644 \
/etc/mirrors-os-vendor \
&& cat \
/etc/mirrors-os-vendor
