FROM node:20-alpine

WORKDIR /app

RUN corepack enable

COPY . .

RUN pnpm install

WORKDIR /app/apps/backend

RUN pnpm build

EXPOSE 9000

CMD ["pnpm", "start"]