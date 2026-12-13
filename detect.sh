#!/bin/bash
set -euo pipefail
IFS=$'\n\t'
set -x

TARGET_MAC='c6:71:04:44:e3:41'
INTERFACE='en0'

arp-scan -T $TARGET_MAC -I $INTERFACE --quiet --localnet | grep $TARGET_MAC | cut -f1 | tee ip.txt | sort -u
