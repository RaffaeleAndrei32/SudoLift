FROM node:20-alpine

# global install of nodemon for development
RUN npm install -g nodemon

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install

COPY . .

# Server listens on port 5000
EXPOSE 5000

# Start the server with nodemon for development
CMD ["nodemon", "index.js"]