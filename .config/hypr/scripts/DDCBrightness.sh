#!/bin/bash
# Increase
if [ "$1" == "--inc" ]; then
    ddcutil setvcp 10 + 10 &
fi

# Decrease
if [ "$1" == "--dec" ]; then
    ddcutil setvcp 10 - 10 &
fi

# Get current level (for the icon label)
if [ "$1" == "--get" ]; then
    ddcutil getvcp 10 | grep -oP 'current value = \s*\K[0-9]+'
fi
