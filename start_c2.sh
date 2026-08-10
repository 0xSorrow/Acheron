#!/usr/bin/env bash
# Clear terminal view and check layout profile integrity
clear
if [ ! -f "config.json" ]; then
    echo "[-] Critical Error: config.json file structure missing."
    exit 1
fi

echo "[*] Initializing Acheron C2 Framework Infrastructure..."
python3 server.py
