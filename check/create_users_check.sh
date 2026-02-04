#!/bin/bash

# Function to verify password using Python crypt
check_password() {
    local user=$1
    local password=$2
    sudo python3 -c "
import crypt, spwd
try:
    stored = spwd.getspwd('$user').sp_pwdp
    if crypt.crypt('$password', stored) == stored:
        exit(0)
    else:
        exit(1)
except:
    exit(1)
" 2>/dev/null
    return $?
}

# Check users exist
if ! id natasha &>/dev/null || ! id harry &>/dev/null || ! id sarah &>/dev/null; then
    echo -e "\e[31mNO PASS - TRY AGAIN!\e[0m"
    echo "One or more users (natasha, harry, sarah) do not exist."
    exit 1
fi

# Check group memberships
if [[ $(id -Gn natasha) != *"starwars"* ]]; then
    echo -e "\e[31mNO PASS - TRY AGAIN!\e[0m"
    echo "natasha is not in the starwars group."
    exit 1
fi

if [[ $(id -Gn harry) != *"starwars"* ]]; then
    echo -e "\e[31mNO PASS - TRY AGAIN!\e[0m"
    echo "harry is not in the starwars group."
    exit 1
fi

if [[ $(id -Gn sarah) != *"startrek"* ]]; then
    echo -e "\e[31mNO PASS - TRY AGAIN!\e[0m"
    echo "sarah is not in the startrek group."
    exit 1
fi

# Check harry's UID
if [[ $(id -u harry) -ne 2000 ]]; then
    echo -e "\e[31mNO PASS - TRY AGAIN!\e[0m"
    echo "harry's UID is not 2000."
    exit 1
fi

# Check sarah's shell (nologin)
sarah_shell=$(getent passwd sarah | cut -d: -f7)
if [[ "$sarah_shell" != "/sbin/nologin" ]] && [[ "$sarah_shell" != "/usr/sbin/nologin" ]]; then
    echo -e "\e[31mNO PASS - TRY AGAIN!\e[0m"
    echo "sarah's shell is not set to nologin."
    exit 1
fi

# Check passwords for all three users
for user in natasha harry sarah; do
    if ! check_password "$user" "nerdzrule"; then
        echo -e "\e[31mNO PASS - TRY AGAIN!\e[0m"
        echo "Password for $user is not set to 'nerdzrule'."
        exit 1
    fi
done

echo -e "\e[32mSUCCESS!\e[0m"
