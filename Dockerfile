FROM node:22.22.0-alpine3.23
RUN addgroup app && adduser -S -G app app
USER app
WORKDIR /app
RUN mkdir data
COPY --chown=app:app package*.json .
RUN npm install
COPY --chown=app:app . .
ENV DB_URI="mongodb://localhost:27017,localhost:27018,localhost:27019/vidly?replicaSet=rs0"
ENV JWT_SECRET="mySecretKey"
ENV PORT=3000
EXPOSE 3000
CMD ["npm", "start"]