# FROM node:20-alpine

# WORKDIR /app

# # Copy package files and install dependencies
# COPY package.json package-lock.json* ./
# RUN npm ci

# # Copy all files
# COPY . .

# # Build the application
# RUN npm run build

# # Expose port
# EXPOSE 3000

# # Start the application
# CMD ["npm", "start"]



FROM node:20-alpine

WORKDIR /app

# Copy package files and install dependencies
COPY package.json package-lock.json* ./
RUN npm ci

# Copy all files
COPY . .

# Build argument for mode (default: production)
ARG MODE=production
ENV NODE_ENV=${MODE}
ENV PORT=3001

# Build only in production mode
RUN if [ "$MODE" = "production" ]; then npm run build; fi

# Expose port
EXPOSE 3001

# Start based on mode (using shell form for conditional)
CMD sh -c "if [ \"$NODE_ENV\" = \"production\" ]; then npm start; else npm run dev; fi"