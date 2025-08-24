#!/bin/bash

#Description# Server Inventory

cat/etc/*release
ip show adress
lshw
dmidecode
uname-r
free-m
lsblk
lscpu
lsusb
lspci
lspci | grep -i vga
