#!/bin/bash

# Install git configurations
sudo apt -y install git
sudo git config --global user.name "<your-name>"
sudo git config --global user.email "<your-email>"

# (Optional) Set git folder configuration for multiple projects
# echo '[user]
# 	email = "<your-email>"
# 	name = "<your-name>"

# [includeIf "gitdir:~/Documents/"]
# 	path = ~/Documents/.gitconfig' > ~/.gitconfig

# Install general packages
sudo apt update
sudo apt -y upgrade
sudo apt -y autoremove
sudo apt -y autoclean
sudo apt -y install wget software-properties-common apt-transport-https
sudo snap install core 
sudo apt-get --only-upgrade install snapd
sudo snap refresh

# (Optional) Install drivers
# sudo apt install ubuntu-drivers-common -y
# sudo ubuntu-drivers autoinstall

# (Optional) Download the amdgpu pro package
# wget https://repo.radeon.com/amdgpu-install/22.40.3/ubuntu/jammy/amdgpu-install_5.4.50403-1_all.deb
# sudo dpkg -i amdgpu-install_5.4.50403-1_all.deb
# sudo apt -fy install
# rm ./amdgpu-install_5.4.50403-1_all.deb
# sudo /usr/bin/amdgpu-install -y --no-dkms

# Install Postman API tester
sudo snap install postman 

# Install Krita editor
sudo apt -y install krita

# Remove Firefox
sudo snap remove firefox

# Install Firefox Developer Edition
wget -O firefox-dev.tar.bz2 "https://download.mozilla.org/?product=firefox-devedition-latest-ssl&os=linux64&lang=en-US"
sudo tar xvjf firefox-dev.tar.bz2 -C /opt/
sudo rm /usr/bin/firefox-dev
sudo ln -s /opt/firefox/firefox /usr/bin/firefox-dev
sudo bash -c '
cat > /usr/share/applications/firefox-dev.desktop <<EOL
[Desktop Entry]
Name=Firefox Developer Edition
Comment=Web Browser
Exec=/usr/bin/firefox-dev
Icon=/opt/firefox/browser/chrome/icons/default/default128.png
Terminal=false
Type=Application
Categories=Network;WebBrowser;
StartupWMClass=firefox-aurora
EOL
'
sudo chmod +x /usr/share/applications/firefox-dev.desktop
# dconf write /org/gnome/shell/favorite-apps "['firefox.desktop', 'org.gnome.Nautilus.desktop', 'org.gnome.Terminal.desktop']"
rm ./firefox-dev.tar.bz2

# Install VS code
wget -O- https://packages.microsoft.com/keys/microsoft.asc | sudo gpg --dearmor | sudo tee /usr/share/keyrings/vscode.gpg
echo deb [arch=amd64 signed-by=/usr/share/keyrings/vscode.gpg] https://packages.microsoft.com/repos/vscode stable main | sudo tee /etc/apt/sources.list.d/vscode.list
sudo apt update
sudo apt -y install code

# (Optional) Install java and android studio
# sudo apt -y install openjdk-11-jdk
# sudo add-apt-repository ppa:maarten-fonville/android-studio -y
# sudo apt update
# sudo apt -y install android-studio
	
# Install Chrome browser
wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo  dpkg -i google-chrome-stable_current_amd64.deb
sudo apt -fy install
rm ./google-chrome-stable_current_amd64.deb

# Install Kazam (video recording)	
sudo apt -y install kazam

# Install MegaSync
wget https://mega.nz/linux/repo/xUbuntu_22.04/amd64/megasync-xUbuntu_22.04_amd64.deb
sudo chmod -R 755 ./megasync-xUbuntu_22.04_amd64.deb
sudo apt -y install ./megasync-xUbuntu_22.04_amd64.deb
rm ./megasync-xUbuntu_22.04_amd64.deb

# (Optional) Install MongoDB Shell
# wget https://downloads.mongodb.com/compass/mongodb-mongosh_1.8.0_amd64.deb
# sudo dpkg -i mongodb-mongosh_1.8.0_amd64.deb
# sudo apt -fy install
# rm ./mongodb-mongosh_1.8.0_amd64.deb

# (Optional) Install MongoDB Compass
# wget https://downloads.mongodb.com/compass/mongodb-compass_1.36.2_amd64.deb
# sudo dpkg -i mongodb-compass_1.36.2_amd64.deb
# sudo apt -fy install
# rm ./mongodb-compass_1.36.2_amd64.deb

# Install Steam for games
sudo add-apt-repository multiverse -y
sudo apt -y install steam

# Install Winrar 
sudo apt -y install unrar
	
# Install Virtual Box
wget -O- https://www.virtualbox.org/download/oracle_vbox_2016.asc | sudo gpg --dearmor --yes --output /usr/share/keyrings/oracle-virtualbox-2016.gpg
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/oracle-virtualbox-2016.gpg] http://download.virtualbox.org/virtualbox/debian $(lsb_release -cs) contrib" | sudo tee /etc/apt/sources.list.d/virtualbox.list
sudo apt update
sudo apt -y install virtualbox-7.0

# Install Slack Desktop
sudo snap remove core18 && sudo snap install core18
sudo snap install slack
	
# Install Authy OTP manager
sudo snap install authy

# Install VLC media player
sudo snap install vlc

# Install Flameshot screenshot
sudo snap install flameshot

# Install Anki flashcards
sudo apt -y install anki

# Install Whatsap for Linux
sudo snap install whatsapp-for-linux

# Install Flameshot
sudo apt -y install flameshot

# Update packages and fix broken ones
sudo apt update
sudo apt -y upgrade
sudo apt -y dist-upgrade
sudo apt -y autoremove
sudo apt -y autoclean

# Install the dconf editor
sudo apt -y install dconf-editor
dconf load / < "./dconf-settings.ini"

# Set picture as Desktop background
sudo cp "./background.jpg" /usr/share/backgrounds
COLOR_SCHEME=$(gsettings get org.gnome.desktop.interface color-scheme)
if [[ "$COLOR_SCHEME" == *"prefer-dark"* ]]; then
    gsettings set org.gnome.desktop.background picture-uri-dark "file:///usr/share/backgrounds/background.jpg"
else
    gsettings set org.gnome.desktop.background picture-uri "file:///usr/share/backgrounds/background.jpg"
fi

# Install ZSH
sudo apt -y install zsh
sudo chsh -s $(which zsh)
yes | sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Add aliases to .zshrc
echo 'alias pull="git pull"' >> ~/.zshrc
echo 'alias lostbranches="git fsck --lost-found | awk '\''/commit/{print $3}'\'' | xargs gitk &"' >> ~/.zshrc
echo 'alias gone="git fetch -p && git branch -vv | grep '\''origin/.*: gone]'\'' | awk '\''{print $1}'\'' | xargs --no-run-if-empty git branch -D"' >> ~/.zshrc
echo 'alias update="pull && gone"' >> ~/.zshrc

# (Optional) Docker and MongoDB aliases
# echo 'alias dockerup="sudo systemctl start docker.service && sudo systemctl start containerd.service && docker compose up -d && sudo docker stop eiq-server && npm start"' >> ~/.zshrc
# echo 'alias dockerdown="sudo systemctl stop docker.service && sudo systemctl stop containerd.service && sudo docker compose down"' >> ~/.zshrc
# echo 'alias serverup="sudo systemctl start mongod && sudo systemctl start redis-server && npm start"' >> ~/.zshrc
# echo 'alias serverdown="sudo systemctl stop mongod && sudo systemctl stop redis-server"' >> ~/.zshrc

# Restart ZSH
exec zsh

# Log off the current user
pkill -KILL -u $(whoami)
