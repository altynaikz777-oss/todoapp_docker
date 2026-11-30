FROM node:22-alpine
#Бұл Prisma PostgreSQL базасына қауіпсіз қосылуы үшін міндетті түрде керек.
RUN apk add --no-cache openssl 
WORKDIR /app

# 1. Dependencies first (cached until package.json / schema change)
COPY package*.json ./
COPY prisma ./prisma
RUN npm install

# 2. Source code and build
COPY tsconfig.json ./
COPY src ./src
COPY public ./public
RUN npm run build

ENV NODE_ENV=production
EXPOSE 3000

# Apply migrations, then start the server
CMD ["sh", "-c", "npx prisma migrate deploy && node dist/index.js"]
