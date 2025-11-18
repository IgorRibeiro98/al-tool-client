ARG NODE_VERSION=22
FROM node:${NODE_VERSION}-alpine

WORKDIR /app

# Copia manifests primeiro para aproveitar cache de build
COPY package*.json ./

# Instala dependências se já existir package.json
RUN if [ -f package.json ]; then npm install; fi

# Copia restante do código (se já existir)
COPY . .

EXPOSE 5173

# Comando padrão (sobreposto pelo docker-compose)
CMD ["npm","run","dev","--","--host"]
