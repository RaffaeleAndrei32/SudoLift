FROM node:20-alpine

WORKDIR /app

# Copiamo i file dei pacchetti per installare le dipendenze
COPY package*.json ./
RUN npm install

# Copiamo tutto il resto dei file di React
COPY . .

# Espone la porta di Vite
EXPOSE 3000

# Avvia Vite permettendo connessioni esterne (fondamentale per Docker)
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0", "--port", "3000"]