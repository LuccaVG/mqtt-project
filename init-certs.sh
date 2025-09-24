#!/bin/bash

# Initialize certificates for MQTT TLS
CERT_DIR="./mosquitto/certs"

# Check if certificates already exist
if [ -f "$CERT_DIR/ca.crt" ] && [ -f "$CERT_DIR/server.crt" ] && [ -f "$CERT_DIR/server.key" ]; then
    echo "Certificates already exist, skipping generation..."
    exit 0
fi

echo "Generating certificates for MQTT TLS..."

# Create certificate directory if it doesn't exist
mkdir -p "$CERT_DIR"

# Use Docker to run OpenSSL and generate certificates
docker run --rm -v "$(pwd)/$CERT_DIR:/certs" -w /certs alpine/openssl:latest sh -c "
    # Generate CA private key
    openssl genrsa -out ca.key 4096

    # Generate CA certificate
    openssl req -new -x509 -days 365 -key ca.key -out ca.crt -subj '/C=US/ST=State/L=City/O=MQTT/OU=CA/CN=mqtt-ca'

    # Generate server private key
    openssl genrsa -out server.key 4096

    # Generate server certificate signing request
    openssl req -new -key server.key -out server.csr -subj '/C=US/ST=State/L=City/O=MQTT/OU=Broker/CN=mqtt-broker'

    # Generate server certificate signed by CA
    openssl x509 -req -in server.csr -CA ca.crt -CAkey ca.key -CAcreateserial -out server.crt -days 365 -extensions v3_req

    # Clean up CSR
    rm server.csr

    # Set appropriate permissions
    chmod 644 *.crt
    chmod 600 *.key
"

echo "Certificates generated successfully!"
echo "CA Certificate: $CERT_DIR/ca.crt"
echo "Server Certificate: $CERT_DIR/server.crt"
echo "Server Private Key: $CERT_DIR/server.key"
