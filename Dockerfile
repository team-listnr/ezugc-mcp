FROM node:20-alpine

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev --ignore-scripts

COPY src ./src
COPY skills ./skills
COPY README.md LICENSE ./

USER node

ENTRYPOINT ["node", "src/index.js"]
