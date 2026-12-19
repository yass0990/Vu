#!/bin/sh

R="raw"
RAW="https://${R}.githubusercontent.com"
GH="https://github.com"

opkg update > /dev/null 2>&1
opkg install wget ca-certificates python3-requests openvpn > /dev/null 2>&1

opkg install enigma2-plugin-extensions-epgimport > /dev/null 2>&1
opkg install enigma2-plugin-systemplugins-serviceapp exteplayer3 gstplayer > /dev/null 2>&1

wget -q --no-check-certificate "$RAW/AMAJamry/AJPanel/main/installer.sh" -O - | /bin/sh
wget -q --no-check-certificate "$RAW/kiddac/Bouquet_Maker_Xtream/main/installer.sh" -O - | /bin/sh
wget -q --no-check-certificate "$GH/s3n0/e2plugins/raw/master/ChocholousekPicons/online-setup" -O - | bash -s install
wget -q --no-check-certificate "$RAW/ciefp/CiefpSettingsT2miAbertis/main/installer.sh" -O - | /bin/sh
wget -q --no-check-certificate "$RAW/OwnerPlugins/CrashlogViewer/main/installer.sh" -O - | /bin/sh
wget -q --no-check-certificate "$RAW/fairbird/RaedQuickSignal/main/installer.sh" -O - | /bin/sh

wget -q --no-check-certificate "$GH/davesayers2014/OpenVPN/raw/PY3/enigma2-plugin-extensions-vpnmanager_1.1.7-py3_all.ipk" -O /tmp/vpn.ipk
opkg install --force-overwrite /tmp/vpn.ipk > /dev/null 2>&1
rm -f /tmp/vpn.ipk

wget -q --no-check-certificate "$RAW/biko-73/OsCam_EMU/main/installer.sh" -O - | /bin/sh
wget -q --no-check-certificate "$RAW/islam-2412/FuryBiss/main/fury/installer.sh" -O - | /bin/sh

opkg clean > /dev/null 2>&1
sleep 2
init 4; sleep 3; init 3
