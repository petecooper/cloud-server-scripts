#!/bin/bash
sudo mkdir -p \
/etc/opt/cloudflare/ \
&& sudo curl -Lo \
/etc/opt/cloudflare/ipv4-cidr.txt \
https://www.cloudflare.com/ips-v4/# \
&& sudo curl -Lo \
/etc/opt/cloudflare/ipv6-cidr.txt \
https://www.cloudflare.com/ips-v6/# \
&& sudo chown \
root:root \
/etc/opt/ \
/etc/opt/cloudflare/ \
&& sudo chmod 755 \
/etc/opt/ \
/etc/opt/cloudflare/ \
&& sudo chown root:sudo \
/etc/opt/cloudflare/*.txt \
&& sudo chmod 755 \
/etc/opt/cloudflare/*.txt \
&& sudo /usr/bin/tree \
-aghpu \
--dirsfirst \
--du \
/etc/opt/
