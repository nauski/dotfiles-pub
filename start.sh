#!/bin/bash

TARGET_FILE="./config/system/boot.nix"

TEMP_FILE=$(mktemp)

grep 'boot.loader' /etc/nixos/configuration.nix > $TEMP_FILE
    awk -v insertion_point="# Bootloader" -v file="$TEMP_FILE" '
        {
            print $0;
            if ($0 ~ insertion_point) { 
                while (getline line < file > 0) {
                    print line;
                }
            }
        }
    ' $TARGET_FILE > "${TARGET_FILE}.new"

    mv "${TARGET_FILE}.new" $TARGET_FILE
    rm $TEMP_FILE

export "NIX_CONFIG=experimental-features = nix-command flakes"

installusername=$(echo $USER)
read -p "Enter Your Username: [ $installusername ] " userName
if [ -z "$userName" ]; then
  userName=$(echo $USER)
else
  if [ $installusername != $userName ]; then
    echo "This will create a hashedPassword for the new user in the options file."
    while true; do
      read -s -p "Enter New User Password: " newPass
      read -s -p "Enter New User Password Again: " newPass2
      if [ $newPass == $newPass2 ]; then
	echo "Passwords Match. Setting password."
	userPassword=$(mkpasswd -m sha-512 $newPass)
	escaped_userPassword=$(echo "$userPassword" | sed 's/\//\\\//g')
	sed -i "/^\s*hashedPassword[[:space:]]*=[[:space:]]*\"/s#\"\(.*\)\"#\"$escaped_userPassword\"#" ./system.nix
	break
      fi
    done
  fi
fi

cp /etc/nixos/hardware-configuration.nix ./hardware.nix
sudo nixos-rebuild switch --flake .
