#!/bin/bash

BOOLEAN_NAME="logrotate_read_inside_containers"

# Check if the SELinux Boolean is currently enabled
if ! sudo getsebool "$BOOLEAN_NAME" 2>/dev/null | grep -q "on"; then
    echo -e "\e[31mNO PASS- TRY AGAIN!\e[0m"
    echo "SELinux boolean $BOOLEAN_NAME is not enabled."
    exit 1
fi

# Check if the SELinux Boolean is set persistently
# semanage boolean -l shows: "boolean_name (on|off , on|off)" where first is current, second is default/persistent
PERSISTENT_STATE=$(sudo semanage boolean -l 2>/dev/null | grep "^$BOOLEAN_NAME" | awk -F'[(),]' '{print $3}' | tr -d ' ')

if [[ "$PERSISTENT_STATE" != "on" ]]; then
    echo -e "\e[31mNO PASS- TRY AGAIN!\e[0m"
    echo "SELinux boolean $BOOLEAN_NAME is not set persistently (use -P flag with setsebool)."
    exit 1
fi

echo -e "\e[32mSUCCESS!\e[0m"
