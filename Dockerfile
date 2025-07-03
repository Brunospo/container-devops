# Etapa 1: Build da aplicação
FROM node:18-alpine3.19 AS builder

WORKDIR /usr/src/app

COPY package.json yarn.lock ./
# COPY package.json yarn.lock .yarnrc.yml ./
# COPY .yarn ./.yarn

RUN yarn

COPY . .

RUN yarn run build

#Sobreescreve o node_modules para remover as dev dependencies
RUN yarn --production && yarn cache clean

# Etapa 2: Imagem final (produção)
FROM node:18-alpine3.19

WORKDIR /usr/src/app

COPY --from=builder /usr/src/app/package.json ./package.json
COPY --from=builder /usr/src/app/node_modules ./node_modules
COPY --from=builder /usr/src/app/dist ./dist

EXPOSE 3000

CMD [ "yarn", "run", "start:prod" ]
