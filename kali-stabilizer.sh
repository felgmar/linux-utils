#!/bin/sh
#
# Kali Linux stabilizer script
# Made by Felipe González Martín
#
# This script switches Kali Linux repositories
# from kali-rolling (bleeding-edge) to the stable
# branch 'kali-last-snapshot'.
#

KALI_ROLLING_BRANCH="kali-rolling"
KALI_STABLE_BRANCH="kali-last-snapshot"
KALI_APT_SOURCES="/etc/apt/sources.list.d/kali.sources"

if [ "$(whoami)" != "root" ]
then
    echo "[!] This script must be run as root."
    exit 1
fi

if ! grep -qi "kali" "/etc/os-release"
then
    echo "[!] Your system seems to not be using Kali Linux."
    exit 1
fi

if [ ! -f "$KALI_APT_SOURCES.save" ]
then
    printf "[+] Backing up $KALI_APT_SOURCES..."
    sudo cp "$KALI_APT_SOURCES" "$KALI_APT_SOURCES.save"
    test $? -eq 0 && printf "%s done\n"
fi

if grep -qi "kali-rolling" "/etc/apt/sources.list.d/kali.sources"
then
    echo "[*] Your Kali Linux instance is using the branch '$KALI_ROLLING_BRANCH'."
else
    cat <<EOF
[*] Your Kali Linux instance is using the branch '$KALI_STABLE_BRANCH'.

You're safe, nothing needs to be done.
EOF
    exit 0
fi

printf "[*] Updating APT cache..."
apt-get update -q && printf "%s done\n" || print "%s failed\n"

exit $?
