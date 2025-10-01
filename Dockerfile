# Fase 1: Construção (Builder)
FROM node:14 AS builder

# Defina o diretório de trabalho
WORKDIR /app

# Copie os arquivos package.json e package-lock.json (ou yarn.lock) para instalar as dependências
COPY package*.json ./

# Instale as dependências
RUN npm install --production

# Copie o código fonte da aplicação
COPY . .

# Realize o build da aplicação, caso seja necessário
RUN npm run build

# Fase 2: Imagem final (Runtime)
FROM node:14-slim

# Defina o diretório de trabalho
WORKDIR /app

# Copie as dependências instaladas da fase anterior
COPY --from=builder /app/node_modules /app/node_modules

# Copie o código da aplicação já compilado
COPY --from=builder /app/dist /app/dist

# Caso use outra pasta de build ou assets, adicione-a aqui

# Expõe a porta que a aplicação vai rodar (exemplo: 3000)
EXPOSE 8080

# Comando para rodar a aplicação
CMD ["npm", "start"]
