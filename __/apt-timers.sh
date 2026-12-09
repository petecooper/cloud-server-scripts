#!/bin/bash
sudo systemctl list-timers --all | grep -E 'apt-daily|apt-daily-upgrade'
