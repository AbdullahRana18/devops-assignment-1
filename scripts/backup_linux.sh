#!/bin/bash

src="$HOME/assignment/linux"
backup="$HOME/assignment/backups"

if [ ! -d "$src" ]; then
    echo "Error: Source folder does not exist"
    exit 1
fi

mkdir -p "$backup"

timestamp=$(date +"%Y-%m-%d-%H%M")

tar -czf "$backup/linux-$timestamp.tar.gz" -C "$HOME/assignment" linux

echo "Backup created successfully"
