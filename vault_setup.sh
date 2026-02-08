#!/bash/bin

#the directory had been created
mkdir secure_vault

#writing the welcome message at the same time creating the files
echo "Welcome to the keys.txt file" > secure_vault/keys.txt
echo "Welcome to the secrets.txt file" > secure_vault/secrets.txt
echo "Welcome to the logs.txt file" > secure_vault/logs.txt

#Print a success message once the directory and files have been fully created
echo "Success! The closet directory and files have been created."

#listing the files in long format after their creation
ls -l secure_vault
