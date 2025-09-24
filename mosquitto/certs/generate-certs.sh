#!/bin/bash

# Script to generate self-signed certificates for MQTT TLS

# Create CA private key
openssl genrsa -out ca.key 4096

# Create CA certificate
openssl req -new -x509 -days 365 -key ca.key -out ca.crt -subj "/C=US/ST=State/L=City/O=Organization/OU=OrgUnit/CN=mqtt-ca"

# Create server private key
openssl genrsa -out server.key 4096

# Create server certificate request
openssl req -new -key server.key -out server.csr -subj "/C=US/ST=State/L=City/O=Organization/OU=OrgUnit/CN=mqtt-broker"

# Create server certificate signed by CA
openssl x509 -req -in server.csr -CA ca.crt -CAkey ca.key -CAcreateserial -out server.crt -days 365

# Create client private key
openssl genrsa -out client.key 4096

# Create client certificate request
openssl req -new -key client.key -out client.csr -subj "/C=US/ST=State/L=City/O=Organization/OU=OrgUnit/CN=mqtt-client"

# Create client certificate signed by CA
openssl x509 -req -in client.csr -CA ca.crt -CAkey ca.key -CAcreateserial -out client.crt -days 365

# Clean up certificate requests
rm server.csr client.csr

echo "Certificates generated successfully!"
