#!/bin/bash

sudo apt install ntpdate
​sudo /etc/init.d/ntp stop
sudo service ntp stop
sudo ntpdate -q 0.us.pool.ntp.org
sudo ntpdate 0.us.pool.ntp.org
​sudo /etc/init.d/ntp start
sudo service ntp start
@xset s noblank
@xset s off
@xset -dpms