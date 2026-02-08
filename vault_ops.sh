#!/bin/bash

# Change directory to ensure we are in the vault
cd secure_vault || { echo "Error: Vault not found"; exit 1; }

while true; do
    echo "--- VAULT OPERATIONS MENU ---"
    echo "1. Add Secret"
    echo "2. Update Secret"
    echo "3. Add Log Entry"
    echo "4. Access Keys"
    echo "5. Exit"
    read -p "Choose an option (1-5): " OPTION

    case $OPTION in
	    1)
            read -p "Enter the secret message to store: " SECRET
            echo "$SECRET" >> secrets.txt
            echo "Secret added successfully."
            ;;

	    2)
            read -p "Enter the secret text you want to replace: " OLD
            read -p "Enter the new secret text: " NEW

            # Check if the old text exists first
            if grep -q "$OLD" secrets.txt; then
                sed -i "s/$OLD/$NEW/g" secrets.txt
                echo "Secret updated!"
            else
                echo "No match found."
            fi
            ;;

	    3)
            read -p "Enter log message: " LOG_MSG
            # $(date) runs the command and puts the result into the string
            echo "$(date): $LOG_MSG" >> logs.txt
            echo "Log entry saved."
            ;;

	    4)
            echo "ACCESS DENIED"
            # We add a log entry of this failed attempt for realism
            echo "$(date): Unauthorized attempt to access keys.txt" >> logs.txt
            ;;

	    5)
            echo "Exiting Vault Operations. Goodbye!"
            break
            ;;

	    *)
            # This handles any input that isn't 1, 2, 3, 4, or 5
            echo "Invalid option. Please try again."
            ;;
    esac
done

echo "Program terminated successfully."
