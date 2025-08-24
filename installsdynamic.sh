#!/bin/bash

#Description: This is the dynamic install for bothe centos or debian
#Date: 8/24/2025

set -e

echo "Ì¥ç Detecting OS..."

if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
    VERSION_ID=$VERSION_ID
else
    echo "‚ùå Cannot detect OS."
    exit 1
fi

echo "Ì∂•Ô∏è OS detected: $OS $VERSION_ID"

setup_apache_ubuntu() {
    echo "Ì≥¶ Installing Apache on Ubuntu..."
    sudo apt-get update
    sudo apt-get install -y apache2

    echo "‚úÖ Apache installed. Setting up web root..."

    sudo chown -R $USER:www-data /var/www/html
    sudo chmod -R 755 /var/www/html

    echo "<!DOCTYPE html>
<html>
<head><title>Welcome</title></head>
<body><h1>Apache is running on Ubuntu!</h1></body>
</html>" | sudo tee /var/www/html/index.html

    sudo systemctl enable --now apache2
    echo "‚úÖ Apache started and enabled on boot (Ubuntu)."
}

setup_apache_centos() {
    echo "Ì≥¶ Installing Apache on CentOS Stream 9..."
    sudo dnf install -y httpd

    echo "‚úÖ Apache installed. Setting up web root..."

    sudo chown -R $USER:apache /var/www/html
    sudo chmod -R 755 /var/www/html

    echo "<!DOCTYPE html>
<html>
<head><title>Welcome</title></head>
<body><h1>Apache is running on CentOS!</h1></body>
</html>" | sudo tee /var/www/html/index.html

    sudo systemctl enable --now httpd
    echo "‚úÖ Apache started and enabled on boot (CentOS)."
}

# Main execution
case "$OS" in
    ubuntu)
        setup_apache_ubuntu
        ;;
    centos)
        if [[ "$VERSION_ID" == "9" || "$VERSION_ID" == "9-stream" ]]; then
            setup_apache_centos
        else
            echo "‚ùå This script supports only CentOS Stream 9."
            exit 1
        fi
        ;;
    *)
        echo "‚ùå Unsupported OS: $OS"
        exit 1
        ;;
esac

echo "Ìºê Web server is ready! Place your HTML/CSS/JS files in /var/www/html/"
