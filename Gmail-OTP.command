#!/bin/sh
cd "$(dirname "$0")" || exit 1
python3 scripts/gmail.py
printf '\nNhấn Enter để đóng cửa sổ.'
read -r answer
