#!/bin/bash

#Time
echo "Updating Timezone..."
sleep 2
sudo timedatectl set-timezone America/Phoenix
sudo bash -c 'cat ./source/ntp.conf > /etc/ntp.conf'
​sudo /etc/init.d/ntp restart
#Set Time Test
clear

echo "Sync Time to Network..."
sleep 2
sudo apt install ntpdate
sudo ntpdate -q 10.59.128.2
sudo service ntp stop
sudo ntpdate 10.59.128.2
​sudo /etc/init.d/ntp start
sudo service ntp start
clear

#Chromium
echo "Adding Browser..."
sleep 5
sudo apt-get install chromium-browser -y
mkdir ~/.config/lxsession
mkdir ~/.config/lxsession/LXDE-pi
#cp ./source/autostart ~/.config/lxsession/LXDE-pi
cp /etc/xdg/lxsession/LXDE-pi/autostart ~/.config/lxsession/LXDE-pi
echo "chromium-browser -kiosk http://nogpwp-mattec:8080/#login" >> ~/.config/lxsession/LXDE-pi/autostart
echo "​sudo /etc/init.d/ntp stop" >> ~/.config/lxsession/LXDE-pi/autostart
echo "​sudo /etc/init.d/ntp start" >> ~/.config/lxsession/LXDE-pi/autostart
echo "matchbox-keyboard" >> ~/.config/lxsession/LXDE-pi/autostart
#sudo bash -c 'cat ./source/autostart > /etc/xdg/lxsession/LXDE-pi/autostart'
sudo cp ./source/hosts /etc/
clear

#Schedule
echo "Scheduling Tasks..."
sleep 2
cp ./source/reboot.py /home/pi/
cp ./source/startup.sh /home/pi/
cat <<EOF | crontab -
0 0 * * * /sbin/reboot
59 1 * * * sudo python /home/pi/reboot.py
0 1 * * * /home/pi/startup.sh
EOF
clear

#Screensaver
echo "Installing Screensaver..."
sleep 2
sudo apt-get install xscreensaver -y
echo "xserver-command=X -s 0 -p 0 -dpms" >> /etc/lightdm/lightdm.conf
clear

#Background
echo "Customizing Desktop..."
sleep 2
sudo cp ./source/background.png /usr/share/rpd-wallpaper/aurora.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/ballon.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/bridge.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/canyon.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/cliff.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/clouds.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/fisherman.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/fjord.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/islands.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/lasers.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/mountain.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/raspberry-pi-logo.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/road.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/sand.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/temple.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/trees.jpg 
sudo cp ./source/background.png /usr/share/rpd-wallpaper/waterfall.jpg 
sudo cp ./source/launch.png /usr/share/raspberrypi-artwork/launch.png
sudo cp ./source/raspberry-pi-logo.png /usr/share/raspberrypi-artwork/raspberry-pi-logo.png
sudo cp ./source/raspberry-pi-logo.svg /usr/share/raspberrypi-artwork/raspberry-pi-logo.svg
sudo cp ./source/raspberry-pi-logo-small.png /usr/share/raspberrypi-artwork/raspberry-pi-logo-small.png
sudo cp ./source/raspitr.png /usr/share/raspberrypi-artwork/raspitr.png
sudo cp ./source/raspberry-pi-logo.png /usr/share/plymouth/themes/pix/splash.png
xset s noblank
xset -dpms
clear

#Games Removal
echo "Removing Games..."
sleep 2
sudo apt-get remove -y --purge python-minecraftpi
rm -rf ~/python_games
clear

#Keyboard
echo "Installing Virtual Keyboard..."
sleep 2
sudo apt-get install matchbox-keyboard -y
clear

#Fixing Missing
echo "Fixing Missing Packages..."
sleep 2
sudo apt-get update --fix-missing
sudo apt autoremove -y
clear

echo "Done..."
sleep 5
clear

echo "Restarting in 10s [Press CTRL+C to Cancel]..."
sleep 1
clear
echo "Restarting in 9s [Press CTRL+C to Cancel]..."
sleep 1
clear
echo "Restarting in 8s [Press CTRL+C to Cancel]..."
sleep 1
clear
echo "Restarting in 7s [Press CTRL+C to Cancel]..."
sleep 1
clear
echo "Restarting in 6s [Press CTRL+C to Cancel]..."
sleep 1
clear
echo "Restarting in 5s [Press CTRL+C to Cancel]..."
sleep 1
clear
echo "Restarting in 4s [Press CTRL+C to Cancel]..."
sleep 1
clear
echo "Restarting in 3s [Press CTRL+C to Cancel]..."
sleep 1
clear
echo "Restarting in 2s [Press CTRL+C to Cancel]..."
sleep 1
clear
echo "Restarting in 1s [Press CTRL+C to Cancel]..."
sleep 1
clear

echo "Restarting..."
sudo reboot
