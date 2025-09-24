#!/bin/bash

echo "=== Testing MQTT TLS Connection ==="

# Check if certificates exist
if [ ! -f "mosquitto/certs/ca.crt" ]; then
    echo "ERROR: Certificates not found. Run ./start.sh first."
    exit 1
fi

# Test TLS connection
echo "Testing TLS MQTT connection (port 8883)..."
timeout 10 docker run --rm --network mqtt_network -v "$(pwd)/mosquitto/certs:/certs:ro" eclipse-mosquitto:2.0.20 mosquitto_sub -h mqtt-broker -p 8883 --cafile /certs/ca.crt -t "sensor/temperature" -C 3

echo ""
echo "=== Certificate Information ==="
openssl x509 -in mosquitto/certs/ca.crt -text -noout | grep -E "(Subject|Issuer|Not Before|Not After)" 2>/dev/null || echo "OpenSSL not available on host system (using Docker containers)"

echo ""
echo "=== TLS Test Complete ==="
