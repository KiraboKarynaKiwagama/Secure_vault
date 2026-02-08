#!/bin/bash

#defined the name of the file being looked for
VAULT="secure_vault"

#starting the command to search for the file
if [ ! -d "$VAULT" ]; then
	echo "Error: The directory '$VAULT' does not exist!"
	exit 1
fi 

#move into the directory so that files can be worked on
cd ~/secure_vault 

#Defining the function to handle the logic for each file
update_file_perm() {
	FILENAME=$1
	DEFAULT_PERM=$2

	echo "__________________________________"
	echo "Current permissions for $FILENAME:"
	ls -l "$FILENAME"

	#Ask the user if they want to change the permissions
	read -p "Do you want to update permissions for $FILENAME? (yes/no):" CHOICE 

if [ "$CHOICE" == "yes" ]; then
	read -p "Enter new permission (e.g., 600):" NEW_PERM

	#check if the user just pressed Enter (empty input)
	if [ -z "$NEW_PERM" ]; then
	      echo "No input detected. Applying default: $DFEAULT_PERM"
	      chmod "$DEFAULT_PERM" "$FILENAME"
      else 
	      chmod "$NEW_PERM" "$FILENAME"
	      echo "Permissions updated to $NEW_PERM."
	fi

elif ["$CHOICE" == "no"]; then
	echo "No changes made to $FILENAME."

else 
	#if they hit enter at the first question or type something else
	echo "Applying default security setting: $DEFAULT_PERM"
	chmod "$DEFAULT_PERM" "$FILENAME"
fi
}

