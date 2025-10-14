#!/bin/bash

echo "Type the new IP address."
read -p "IP: " x
echo "Changing the new IP address [${x}]..."
sudo ifconfig eth0 ${x} netmask 255.255.255.0