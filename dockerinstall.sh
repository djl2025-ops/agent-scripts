#Description: Docker Install
#Date:8/24/2025

echo "Ì¥ç Detecting OS..."

if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
    VERSION_ID=$VERSION_ID
else
    echo "‚ùå Cannot detect OS."
    exit 1
fi
 
if 
["$OS" = centos] then
 
sudo dnf install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "please make sure the fingerprint for the GPG key matches code here:060A 61C5 1B55 8A7F 742B 77AA C52F EB6B 621E 9F35"
echo " if they do please Accept"

echo "system is installing... this may take some time"
sleep 3

sudo systemctl enable --now docker

echo "you now are in Docker Engine"

echo " we are verify instalation"

sudo docker run hello-world

echo "Installation was Succesfull!" 

elif ["$OS" = debian] then

sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
echo "you now are in Docker Engine"

echo " we are verify instalation"

sudo docker run hello-world

echo "Installation was Succesfull!"
