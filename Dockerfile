# Use Node.js official image
FROM node:18

# Set working directory
WORKDIR /usr/src/app

# Copy package.json and install dependencies
COPY app/package*.json ./
RUN npm install

# Copy application code
COPY app/ .

# Expose app port
EXPOSE 3000

# Start the app
CMD ["npm", "start"]
