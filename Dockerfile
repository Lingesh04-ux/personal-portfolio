# --- Stage 1: Build the React + Vite app ---
FROM node:22-alpine AS builder
WORKDIR /app

# Copy package files first so Docker caches npm dependencies
COPY package*.json ./
RUN npm install

# Copy the rest of your source code and build the production bundle
COPY . .
RUN npm run build

# --- Stage 2: Serve the built app with Nginx ---
FROM nginx:alpine

# Replace default Nginx config with our React Router config
# COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy only the compiled static files from Stage 1
COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]