#!/bin/bash
sudo rm -f \
/etc/apt/sources.list.d/netselect-apt.list \
&& sudo netselect-apt \
--sources \
--nonfree \
--outfile \
/etc/apt/sources.list.d/netselect-apt.list \
&& sudo apt update \
&& sudo tree \
-aghpu \
--dirsfirst \
--du \
/etc/apt/sources.list.d/
