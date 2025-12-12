#!/bin/sh
# Script for updated and clean the system GNU/Linux (APT)

yad --title="Taketo Cleaner v0.0.1" \
    --image="stop" \
    --window-icon="info" \
    --center \
    --width=350 \
    --timeout=5 \
    --no-buttons \
    --timeout-indicator=bottom \
    --text="System Cleaner for GNU/Linux" \
    --text-align=center

yad --title="Taketo Cleaner v0.0.1" \
    --image="stop" \
    --window-icon="info" \
    --center \
    --width=350 \
    --timeout=5 \
    --no-buttons \
    --timeout-indicator=bottom \
    --text="Update Repositories and Packages" \
    --text-align=center

echo "----Update Repositories and Packages"
sudo apt update 
sudo apt upgrade -y
sudo apt full-upgrade -y # Optional:Complete Update

yad --title="Taketo Cleaner v0.0.1" \
    --image="stop" \
    --window-icon="info" \
    --center \
    --width=350 \
    --timeout=5 \
    --no-buttons \
    --timeout-indicator=bottom \
    --text="Clean Wasted Packages" \
    --text-align=center

echo "-----Clean Wasted Packages"
sudo apt autoremove -y
sudo apt clean

yad --title="Taketo Cleaner v0.0.1" \
    --image="stop" \
    --window-icon="info" \
    --center \
    --width=350 \
    --timeout=5 \
    --no-buttons \
    --timeout-indicator=bottom \
    --text="Update Snap Packages" \
    --text-align=center
echo "-----Update Snap Packages"

# snap refresh # For Snap Packages
# flatpak update -y # For Flatpak Packages

yad --title="Taketo Cleaner v0.0.1" \
    --image="stop" \
    --window-icon="info" \
    --center \
    --width=350 \
    --timeout=5 \
    --no-buttons \
    --timeout-indicator=bottom \
    --text="Clean Terminal" \
    --text-align=center
echo "-----Clean Terminal"
clear

yad --title="Taketo Cleaner v0.0.1" \
    --image="stop" \
    --window-icon="info" \
    --center \
    --width=350 \
    --timeout=5 \
    --no-buttons \
    --timeout-indicator=bottom \
    --text="System Updated and Cleaned" \
    --text-align=center

exit
