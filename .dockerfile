FROM node:22-alpine

WORKDIR /app

# files that we want to copy. in my case i am copying everything.
# this will also cp node_modules. so we will add that to dockerignore.
COPY . .

RUN npm install
RUN npm run build

EXPOSE 3000

CMD ["node", "src/index.js"]