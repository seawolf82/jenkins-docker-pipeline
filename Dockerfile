# Usa un'immagine leggera di Node
FROM node:18-slim

# Crea la cartella di lavoro nel container
WORKDIR /app

# Copia i file dei pacchetti e installa le dipendenze
COPY package*.json ./
RUN npm install

# Copia il resto del codice
COPY . .

# Espone la porta 3000
EXPOSE 3000

# Comando per avviare l'app
CMD ["npm", "start"]
