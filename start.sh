#!/bin/bash

echo "=== Starting MQTT TLS Project ==="

# Generate certificates first
echo "1. Generating TLS certificates..."
chmod +x init-certs.sh
./init-certs.sh

if [ ! -f "mosquitto/certs/ca.crt" ]; then
    echo "ERROR: Certificate generation failed!"
    exit 1
fi

# Stop existing containers
echo "2. Stopping existing containers..."
docker-compose down -v

# Build and start services
echo "3. Building and starting services..."
docker-compose up --build -d

# Wait for services to start
echo "4. Waiting for services to initialize..."
sleep 15

# Show status
echo "5. Service status:"
docker-compose ps

echo ""
echo "=== Project Started Successfully ==="
echo "Services running with TLS encryption on port 8883"
echo ""
echo "Commands:"
echo "  View logs: docker-compose logs -f"
echo "  Stop:      docker-compose down"
echo "  Restart:   docker-compose restart"
