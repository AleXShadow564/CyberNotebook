#!/bin/bash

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

# Controllo privilegi di root
if [ "$EUID" -ne 0 ]; then
  printf "%s[-] Errore: esegui questo script come root (usa: sudo %s)%s\n" "$BOLD_RED" "$0" "$NC" >&2
  exit 1
fi

printf "%s[*] Aggiornamento della lista dei pacchetti e upgrade del sistema in corso...%s\n" "$BOLD_BLUE" "$NC"
apt update && apt full-upgrade -y

printf "%s[*] Installazione dei tool principali...%s\n" "$BOLD_BLUE" "$NC"
PACKAGES=(
  bloodhound
  seclists
  bloodyad
  pspy
  chisel
  chisel-common-binaries
  libreoffice
  libreoffice-l10n-it
  vlc
  qbittorrent
  rubeus
  default-jdk
  torbrowser-launcher
  sl
  faketime
  android-sdk
  adb
  fastboot
  obsidian
  brasero
)

for pkg in "${PACKAGES[@]}"; do
  printf "%s[*] Installazione di %s...%s\n" "$BOLD_BLUE" "$pkg" "$NC"
  if ! apt install -y "$pkg"; then
    printf "%s[!] Attenzione: impossibile installare %s (pacchetto non trovato o errore), proseguo...%s\n" "$BOLD_YELLOW" "$pkg" "$NC" >&2
  fi
done

# ==============================================================================
# WALLPAPERS UFFICIALI, LEGACY E COMMUNITY KALI LINUX
# ==============================================================================

printf "%s[*] Installazione dei pacchetti wallpaper di Kali Linux...%s\n" "$BOLD_BLUE" "$NC"
WALLPAPERS=(
  kali-wallpapers-2026
  kali-wallpapers-2025
  kali-wallpapers-2024
  kali-wallpapers-2023
  kali-wallpapers-2022
  kali-wallpapers-2020.4
  kali-wallpapers-2019.4
  kali-wallpapers-legacy
  kali-wallpapers-community
)

for wp in "${WALLPAPERS[@]}"; do
  printf "%s[*] Installazione di %s...%s\n" "$BOLD_BLUE" "$wp" "$NC"
  if ! apt install -y "$wp"; then
    printf "%s[!] Avvertimento: pacchetto %s non trovato o non disponibile, proseguo...%s\n" "$BOLD_YELLOW" "$wp" "$NC" >&2
  fi
done

printf "%s[+] Configurazione completata con successo!%s\n" "$BOLD_GREEN" "$NC"
