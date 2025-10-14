#!/bin/bash

sudo ntpdate -q 10.59.128.2
sudo service ntp stop
sudo ntpdate 10.59.128.2
​sudo /etc/init.d/ntp start
sudo service ntp start