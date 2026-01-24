#!/bin/bash

echo "Creating theme directory at /usr/share/plymouth/themes ..."

sudo mkdir /usr/share/plymouth/themes/VRC-Plymouth-theme/

if [[ -d /usr/share/plymouth/themes/VRC-Plymouth-theme ]]; then
  echo "Theme directory sucessfuly created"
else
  echo "! Error while creating theme directory: please proceed manually"
  exit 1
fi

echo "Copying theme contents..."

sudo cp -r /home/$USER/VRC-Plymouth-theme/ /usr/share/plymouth/themes/VRC-Plymouth-theme/

a1=`diff -rq /home/$USER/VRC-Plymouth-theme /usr/share/plymouth/themes/VRC-Plymouth-theme/`

if [[ $a1 > /dev/null ]]; then
  echo "Theme sucessfuly copied. installing the theme..."
else
  echo "! An error occured while copying theme contents. Please proceed manually"
  exit 1
fi

sudo plymouth-set-default-theme -R VRC-Plymouth-theme

echo "Theme installed. Updating GRUB config..."

sudo grub-mkconfig -o /boot/grub/grub.cfg

echo "All done! Theme will be applied after reboot"
