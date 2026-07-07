echo "============== File Decryption ==============="

read -p "Enter encrypted filename: " file

if [ ! -f "$file"]; then 
    echo "Encrypted file not found. "
    exit 1

fi

output="${file%.enc}"

openssl enc -d -aes-256-cbc -in "$file" -out "$output"

echo "Decryption Completed."
