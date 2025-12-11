#!/bin/sh
# Script para actualizar y limpiar el sistema linux (APT)

yad --title="Taketo Cleaner" --width=400 --text="Update Repositories and Packages"
echo "----Update Repositories and Packages"
sudo apt update 
sudo apt upgrade -y
sudo apt full-upgrade -y # Optional:Complete Update

yad --title="Taketo Cleaner" --width=400 --text="Clean Wasted Packages"
echo "-----Clean Wasted Packages"
sudo apt autoremove -y
sudo apt clean

yad --title="Taketo Cleaner" --width=400 --text="Update Snap Packages"
echo "-----Update Snap Packages"
# snap refresh # For Snap Packages
# flatpak update -y # For Flatpak Packages

yad --title="Taketo Cleaner" --width=400 --text="Clean Terminal"
echo "-----Clean Terminal"
clear

yad --title="Taketo Cleaner" --width=400 --text="System Updated and Cleaned"
exit
