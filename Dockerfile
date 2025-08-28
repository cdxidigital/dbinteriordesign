# Use Node base image
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# Copy all source code
COPY . .

# Expose frontend & backend ports
EXPOSE 4000 5173

# Default command (can be changed for dev/prod)
CMD ["npm", "run", "dev"]