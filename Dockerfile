FROM node:23-alpine
WORKDIR /app

# Install pnpm
RUN npm install -g pnpm

# Copy package files and install dependencies
COPY package.json pnpm-lock.yaml ./
RUN pnpm install --prod

# Copy application files
COPY . .

# Set environment variables
ENV NODE_ENV=production

# Create data directory and set permissions
RUN mkdir -p /app/data

# Hints for users, ports are actually configurable
VOLUME ["/app/data"]
EXPOSE 80/tcp 443/tcp

# Start the application
CMD ["node", "server.js"]
