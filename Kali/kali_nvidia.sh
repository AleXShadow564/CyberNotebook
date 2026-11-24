#!/usr/bin/env bash

# ==============================================================================
# Script di installazione Driver NVIDIA e CUDA Toolkit per Kali Linux
# Basato fedelmente sulla guida ufficiale di Kali Linux
# ==============================================================================

set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

# Colori in grassetto (attivati solo se l'output è un terminale)
if [ -t 1 ]; then
  BOLD_BLUE=$'\033[1;34m'
  BOLD_YELLOW=$'\033[1;33m'
  BOLD_GREEN=$'\033[1;32m'
  BOLD_RED=$'\033[1;31m'
  NC=$'\033[0m'
else
  BOLD_BLUE=""
  BOLD_YELLOW=""
  BOLD_GREEN=""
  BOLD_RED=""
  NC=""
fi

printf "%s[*] Avvio procedura di installazione driver NVIDIA e CUDA su Kali Linux...%s\n" "$BOLD_BLUE" "$NC"

# Verifica permessi di root
if [ "$EUID" -ne 0 ]; then
  printf "%s[-] Errore: esegui questo script come root (es. sudo %s)%s\n" "$BOLD_RED" "$0" "$NC" >&2
  exit 1
fi

# 1. Verifica dei repository contrib e non-free
printf "%s[1/5] Verifica dei repository contrib e non-free...%s\n" "$BOLD_BLUE" "$NC"
if grep -q "contrib" /etc/apt/sources.list.d/kali.sources 2>/dev/null || grep -q "contrib" /etc/apt/sources.list 2>/dev/null; then
  printf "%s[+] Repository contrib/non-free trovati.%s\n" "$BOLD_GREEN" "$NC"
else
  printf "%s[-] Errore: 'contrib' e 'non-free' non sembrano configurati nei sorgenti APT.%s\n" "$BOLD_RED" "$NC" >&2
  printf "%s[!] Assicurati che /etc/apt/sources.list.d/kali.sources contenga: Components: main contrib non-free non-free-firmware%s\n" "$BOLD_YELLOW" "$NC" >&2
  exit 1
fi

# 2. Aggiornamento del sistema e controllo riavvio richiesto
printf "%s[2/5] Aggiornamento completo del sistema (apt update && full-upgrade)...%s\n" "$BOLD_BLUE" "$NC"
apt update && apt full-upgrade -y

if [ -f /var/run/reboot-required ]; then
  printf "%s[!] Avvertimento: è necessario riavviare il sistema per applicare l'aggiornamento del kernel.%s\n" "$BOLD_YELLOW" "$NC"
  reboot -f
fi

# 3. Installazione dei Linux Headers e kbuild
printf "%s[3/5] Installazione dei Linux Headers...%s\n" "$BOLD_BLUE" "$NC"
apt install -y "linux-headers-$(uname -r)" linux-headers-amd64

# 4. Rilevamento GPU (informativo)
printf "%s[4/5] Rilevamento scheda video...%s\n" "$BOLD_BLUE" "$NC"
lspci | grep -i vga || true

# 5. Installazione Driver NVIDIA e CUDA Toolkit
printf "%s[5/5] Installazione di nvidia-driver e nvidia-cuda-toolkit...%s\n" "$BOLD_BLUE" "$NC"
apt install -y nvidia-driver nvidia-cuda-toolkit

# Rimozione eventuale conflitto mesa-opencl-icd se presente (come da guida)
if dpkg -l | grep -q "mesa-opencl-icd"; then
  printf "%s[!] Avvertimento: rimozione del pacchetto in conflitto mesa-opencl-icd...%s\n" "$BOLD_YELLOW" "$NC"
  apt remove -y mesa-opencl-icd
fi

printf "%s==============================================================================%s\n" "$BOLD_GREEN" "$NC"
printf "%s[+] Installazione completata con successo!%s\n" "$BOLD_GREEN" "$NC"
printf "%s[!] Avvertimento: È NECESSARIO RIAVVIARE IL SISTEMA per caricare il modulo kernel 'nvidia' e disabilitare 'nouveau'.%s\n" "$BOLD_YELLOW" "$NC"
printf "%s[*] Dopo il riavvio, verifica l'installazione con i comandi:%s\n" "$BOLD_BLUE" "$NC"
printf "  - nvidia-smi\n"
printf "  - hashcat -I && hashcat -b | uniq\n"
printf "%s==============================================================================%s\n" "$BOLD_GREEN" "$NC"

read -r -p "Vuoi riavviare il sistema adesso? (s/N): " choice
case "$choice" in 
  s|S|y|Y ) reboot -f;;
  * ) printf "%s[!] Ricordati di riavviare manualmente prima di usare la GPU.%s\n" "$BOLD_YELLOW" "$NC";;
esac