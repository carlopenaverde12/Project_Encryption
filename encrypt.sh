echo "================= File Encryption ============="

read -p "Enter filename: " file

if [ ! -f "$file"]; then
    echo "FIle not found."
    exit 1

fi

openssl enc -aes-256-cbc -salt -in "$file" -out "$file.enc"

echo "Encryption Completed." 
