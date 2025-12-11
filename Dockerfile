FROM node:24 AS build

WORKDIR /tmp/build_1234

COPY package.json package-lock.json ./
RUN npm ci

COPY ./ ./
RUN npm run build

FROM node:24 AS runtime

WORKDIR /app

COPY --from=build /tmp/build_1234 /app
CMD npm run serve
