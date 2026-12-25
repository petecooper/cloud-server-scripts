#!/bin/bash
sudo rm -f \
/etc/apt/sources.list.d/netselect-apt.list \
/etc/apt/sources.list.d/netselect-apt.sources \
&& sudo netselect-apt \
--sources \
--nonfree \
--outfile \
/etc/apt/sources.list.d/netselect-apt.list \
&& yes | sudo apt modernize-sources \
&& sudo rm -f \
/etc/apt/sources.list.d/*.list.bak \
&& sudo apt update \
&& sudo tree \
-aghpu \
--dirsfirst \
--du \
/etc/apt/sources.list.d/
