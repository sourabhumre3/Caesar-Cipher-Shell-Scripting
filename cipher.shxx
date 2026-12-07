#!/bin/bash

# ==================================
# Caesar Cipher Tool
# Developed using Bash Shell Script
# ==================================

encrypt() {
    local text="$1"
    local shift=$2

    echo "$text" | tr 'A-Za-z' \
    "$(echo "$shift" | awk '{
        s=$1%26
        for(i=0;i<26;i++) {
            printf "%s", substr("ABCDEFGHIJKLMNOPQRSTUVWXYZ", (i+s)%26+1, 1)
        }
        for(i=0;i<26;i++) {
            printf "%s", substr("abcdefghijklmnopqrstuvwxyz", (i+s)%26+1, 1)
        }
    }')"
}

decrypt() {
    local text="$1"
    local shift=$2
    encrypt "$text" $(( (26 - shift % 26) % 26 ))
}

while true
do
    echo "================================"
    echo "       CAESAR CIPHER TOOL"
    echo "================================"
    echo "1. Encryption"
    echo "2. Decryption"
    echo "3. Exit"
    echo "================================"

    read -p "Enter your choice: " choice

    case $choice in

        1)
            read -p "Enter plaintext: " text
            read -p "Enter shift key (1-25): " key

            if [[ "$key" =~ ^[0-9]+$ ]] && (( key >= 1 && key <= 25 )); then
                echo "Encrypted Text:"
                encrypt "$text" "$key"
            else
                echo "Invalid shift key!"
            fi
            ;;

        2)
            read -p "Enter ciphertext: " text
            read -p "Enter shift key (1-25): " key

            if [[ "$key" =~ ^[0-9]+$ ]] && (( key >= 1 && key <= 25 )); then
                echo "Decrypted Text:"
                decrypt "$text" "$key"
            else
                echo "Invalid shift key!"
            fi
            ;;

        3)
            echo "Exiting Caesar Cipher Tool..."
            exit 0
            ;;

        *)
            echo "Invalid choice! Try again."
            ;;
    esac

    echo
done

