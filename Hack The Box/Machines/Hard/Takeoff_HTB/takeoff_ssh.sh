#!/bin/sh

echo "tool per creare chiavi SSH nel container della macchina Takeoff HTB"

echo "[*] creazione cartella .ssh..."
mkdir -p /root/.ssh
echo "[+] cartella creata"

echo "<CHIAVE-PUBBLICA>" >> /root/.ssh/authorized_keys
echo "[+] chiave aggiunta"

chmod 700 /root/.ssh

chmod 600 /root/.ssh/authorized_keys

chown -R 1001:1001 /root/.ssh