#!/bin/bash
curl -s https://www.debian.org/mirror/list-full | \
grep 'ftp.*debian\.org</tt>' | \
sed 's/Site: <tt>//;s/<\/tt><br>//' \
2>&1 | sudo tee \
/etc/mirrors-debianorg \
> /dev/null \
&& chown \
root:sudo \
/etc/mirrors-debianorg \
&& chmod \
644 \
/etc/mirrors-debianorg \
&& cat \
/etc/mirrors-debianorg
