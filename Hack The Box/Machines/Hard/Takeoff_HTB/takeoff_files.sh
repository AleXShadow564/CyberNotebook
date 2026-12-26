#!/bin/bash

echo "Tool per prelevare i file necessari per la shell nel container n8n"

ip=10.10.15.84
porta=8000

file=("takeoff_container.py" "execute_command_node.json")

for f in "${file[@]}"
    do
        wget http://$ip:$porta/$f
    done
