#!/bin/bash

echo "Checking system..."

if [ -d "/wrongfolder" ]; then
    echo "User directory exists."
    exit 0
else
    echo "User directory not found."
    exit 1
fi
