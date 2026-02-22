FROM node:20-alpine

# Install pnpm
RUN npm install -g pnpm

# Set working directory
WORKDIR /app

# Copy strictly package files first to leverage Docker cache
COPY package.json pnpm-lock.yaml ./

# Install production dependencies
RUN pnpm install --prod --frozen-lockfile

# Copy the compiled index.js
COPY index.js ./

# Start the application
CMD ["npm", "start"]
