#!/bin/bash

#defined the name of the file being looked for
VAULT="secure_vault"

#starting the command to search for the file
if [ ! -d "$VAULT" ]:; then
	echo "Error: The directory '$VAULT' does not exist!"
	exit 1
fi 

ls -l


