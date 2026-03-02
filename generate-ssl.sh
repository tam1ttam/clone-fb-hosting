#!/bin/bash
# Script to generate self-signed SSL certificate for development

# Create SSL directory if not exists
mkdir -p ./nginx/ssl

# Generate private key
openssl genrsa -out ./nginx/ssl/socialnetwork.local.key 2048

# Generate certificate signing request
openssl req -new -key ./nginx/ssl/socialnetwork.local.key -out ./nginx/ssl/socialnetwork.local.csr -subj "/C=VN/ST=HoChiMinh/L=HoChiMinh/O=SocialNetwork/CN=socialnetwork.local"

# Generate self-signed certificate
openssl x509 -req -days 365 -in ./nginx/ssl/socialnetwork.local.csr -signkey ./nginx/ssl/socialnetwork.local.key -out ./nginx/ssl/socialnetwork.local.crt

# Set proper permissions
chmod 600 ./nginx/ssl/socialnetwork.local.key
chmod 644 ./nginx/ssl/socialnetwork.local.crt

# Clean up CSR file
rm ./nginx/ssl/socialnetwork.local.csr

echo "SSL certificate generated successfully!"
echo "Certificate: ./nginx/ssl/socialnetwork.local.crt"
echo "Private Key: ./nginx/ssl/socialnetwork.local.key"
echo ""
echo "Add this line to your hosts file:"
echo "127.0.0.1 socialnetwork.local www.socialnetwork.local"