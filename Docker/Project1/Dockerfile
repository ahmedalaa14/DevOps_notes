FROM node:22-alpine AS base

WORKDIR /app

COPY package.json ./
RUN npm install

ENV PORT=3000

EXPOSE 3000

FROM base AS development

ENV NODE_ENV=development

COPY --chown=node:node server.js ./

USER node

CMD ["npm", "run", "dev"]

FROM base AS production

ENV NODE_ENV=production

RUN npm prune --omit=dev
COPY --chown=node:node server.js ./

USER node

CMD ["npm", "start"]
