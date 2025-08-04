# Etapa 1: Construcción
FROM node:20 as build-stage

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .
RUN npm run build

# Etapa 2: Servir con un servidor estático
FROM node:20 as production-stage

WORKDIR /app

# Instalamos el servidor estático
RUN npm install -g serve

# Copiamos el resultado de la build
COPY --from=build-stage /app/dist .

# Exponemos el puerto 8080
EXPOSE 8080

# Comando por defecto para servir
CMD ["serve", "-s", ".", "-l", "8080"]
