#!/bin/bash

# ==========================================
# PROJECT: CAESAR CIPHER SECURITY TOOL
# LANGUAGE: BASH SHELL SCRIPTING
# ==========================================

encrypt() {
    local text="$1"
    local shift=$(( $2 % 26 ))

    local upper="ABCDEFGHIJKLMNOPQRSTUVWXYZ"
    local lower="abcdefghijklmnopqrstuvwxyz"

    local shifted_upper="${upper:shift}${upper:0:shift}"
    local shifted_lower="${lower:shift}${lower:0:shift}"

    printf '%s\n' "$text" | tr \
        "$upper$lower" \
        "$shifted_upper$shifted_lower"
}

decrypt() {
    local text="$1"
    local shift=$(( (26 - ($2 % 26)) % 26 ))

    encrypt "$text" "$shift"
}



brute_force() {
    local text="$1"

    echo
    echo "========== BRUTE FORCE RESULTS =========="

    for ((key=1; key<=25; key++))
    do
        result=$(decrypt "$text" "$key")
        echo "Key $key: $result"
    done

    echo "========================================="
}


while true
do
    echo
    echo "=================================="
    echo "       CAESAR CIPHER TOOL"
    echo "=================================="
    echo "1. Encryption"
    echo "2. Decryption"
    echo "3. Brute Force Attack"
    echo "4. Exit"
    echo "=================================="

    read -r -p "Enter your choice: " choice

    case "$choice" in

        1)
            read -r -p "Enter plaintext: " text
            read -r -p "Enter shift key (1-25): " key

            if [[ "$key" =~ ^[0-9]+$ ]] &&
               (( 10#$key >= 1 && 10#$key <= 25 )); then

                echo "Encrypted Text:"
                encrypt "$text" "$key"
            else
                echo "Invalid shift key!"
            fi
            ;;

        2)
            read -r -p "Enter ciphertext: " text
            read -r -p "Enter shift key (1-25): " key

            if [[ "$key" =~ ^[0-9]+$ ]] &&
               (( 10#$key >= 1 && 10#$key <= 25 )); then

                echo "Decrypted Text:"
                decrypt "$text" "$key"
            else
                echo "Invalid shift key!"
            fi
            ;;

        3)
            read -r -p "Enter ciphertext: " text
            brute_force "$text"
            ;;

        4)
            echo "Exiting Caesar Cipher Tool..."
            exit 0
            ;;

        *)
            echo "Invalid choice! Try again."
            ;;
    esac
done

