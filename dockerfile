# Use official Node.js LTS image
FROM node:18-alpine

# Set the working directory in the container
WORKDIR /app

# Copy package.json and install dependencies first (for layer caching)
COPY package*.json ./
RUN npm install --production

# Copy the rest of the app code
COPY . .

# Expose the port Azure App Service expects (same as WEBSITES_PORT)
EXPOSE 3000

# Start the app
CMD ["npm", "start"]
