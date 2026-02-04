#!/bin/bash

MOUNT_POINT="/mydata"

# Check if the partition is currently mounted on /mydata with vfat
if ! mount | grep -q "$MOUNT_POINT type vfat"; then
    echo -e "\e[31mNO PASS- TRY AGAIN!\e[0m"
    echo "$MOUNT_POINT is not mounted with vfat filesystem."
    exit 1
fi

# Check if mount is persistent in /etc/fstab (by mount point or UUID)
# Get the device mounted on /mydata
DEVICE=$(mount | grep "$MOUNT_POINT type vfat" | awk '{print $1}')
UUID=$(sudo blkid -s UUID -o value "$DEVICE" 2>/dev/null)

if ! grep -Eq "($DEVICE|UUID=$UUID).*$MOUNT_POINT.*vfat" /etc/fstab; then
    echo -e "\e[31mNO PASS- TRY AGAIN!\e[0m"
    echo "$MOUNT_POINT is mounted but not configured persistently in /etc/fstab."
    exit 1
fi

echo -e "\e[32mSUCCESS!\e[0m"
