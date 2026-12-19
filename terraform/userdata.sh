
#!/bin/bash

set -e

# Update packages
apt-get update -y

# Install Docker
apt-get install -y docker.io docker-compose-v2

# Start Docker
systemctl enable docker
systemctl start docker

# Create application directory
mkdir -p /opt/ecommerce
cd /opt/ecommerce

# Create Docker network
docker network create ecommerce-network || true

# Pull Docker Hub images
docker pull gaurydocker/ecommerce-user-service:1.0
docker pull gaurydocker/ecommerce-product-service:1.0
docker pull gaurydocker/ecommerce-cart-service:1.0
docker pull gaurydocker/ecommerce-order-service:1.0
docker pull gaurydocker/ecommerce-frontend:1.0

# Create deployment compose file
cat <<'EOF' > docker-compose.yml
services:

  mongodb:
    image: mongo:7.0
    container_name: ecommerce-mongodb
    restart: always
    volumes:
      - mongodb_data:/data/db
    networks:
      - ecommerce-network

  user-service:
    image: gaurydocker/ecommerce-user-service:1.0
    container_name: ecommerce-user-service
    restart: always
    environment:
      MONGODB_URI: mongodb://mongodb:27017/ecommerce_users
    ports:
      - "3001:3001"
    depends_on:
      - mongodb
    networks:
      - ecommerce-network

  product-service:
    image: gaurydocker/ecommerce-product-service:1.0
    container_name: ecommerce-product-service
    restart: always
    environment:
      MONGODB_URI: mongodb://mongodb:27017/ecommerce_products
    ports:
      - "3002:3002"
    depends_on:
      - mongodb
    networks:
      - ecommerce-network

  cart-service:
    image: gaurydocker/ecommerce-cart-service:1.0
    container_name: ecommerce-cart-service
    restart: always
    environment:
      MONGODB_URI: mongodb://mongodb:27017/ecommerce_carts
    ports:
      - "3003:3003"
    depends_on:
      - mongodb
    networks:
      - ecommerce-network

  order-service:
    image: gaurydocker/ecommerce-order-service:1.0
    container_name: ecommerce-order-service
    restart: always
    environment:
      MONGODB_URI: mongodb://mongodb:27017/ecommerce_orders
    ports:
      - "3004:3004"
    depends_on:
      - mongodb
    networks:
      - ecommerce-network

  frontend:
    image: gaurydocker/ecommerce-frontend:1.0
    container_name: ecommerce-frontend
    restart: always
    ports:
      - "80:80"
    depends_on:
      - user-service
      - product-service
      - cart-service
      - order-service
    networks:
      - ecommerce-network

networks:
  ecommerce-network:
    driver: bridge

volumes:
  mongodb_data:
EOF

# Deploy containers
docker compose up -d

# Show running containers
docker ps
