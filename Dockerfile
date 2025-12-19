# Usamos la versión de Node que te pidieron
FROM node:21.6.2

# Crear directorio de la app
WORKDIR /usr/src/app

# Copiar archivos de dependencias
COPY package*.json ./

# Instalar librerías
RUN npm install

# Copiar el resto del código (src, server.js, etc.)
COPY . .

# Exponer el puerto que definimos
EXPOSE 8080

# Comando para arrancar
CMD [ "npm", "start" ]