# 1. Create the directory
mkdir -p ./nginx/certs

# 2. Generate the Private Key
openssl genrsa -out ./nginx/certs/privkey.pem 4096

# 3. Generate the Self-Signed Certificate
openssl req -new -x509 -days 365 -key ./nginx/certs/privkey.pem \
    -out ./nginx/certs/fullchain.pem -subj "/C=US/ST=State/L=City/O=MyAI/CN=localhost"

# 4. Generate stronger Diffie-Hellman parameters (Optional but recommended)
openssl dhparam -out ./nginx/certs/dhparam.pem 4096