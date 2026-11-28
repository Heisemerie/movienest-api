FROM node:22.22.0-alpine3.23

RUN addgroup app && adduser -S -G app app
USER app

WORKDIR /app
RUN mkdir data
COPY --chown=app:app package*.json .
RUN npm install
COPY --chown=app:app . .

EXPOSE 3000

CMD ["npm", "start"]