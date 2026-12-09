FROM node:22-alpine

WORKDIR /app

COPY --chown=node:node package.json ./

RUN npm install

COPY --chown=node:node server.js ./

USER node

ENV PORT=3000
EXPOSE ${PORT}

CMD ["npm", "run", "dev"]
