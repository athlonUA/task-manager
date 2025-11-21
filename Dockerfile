FROM node:24-alpine

WORKDIR /app

RUN apk update && apk add --no-cache python3 g++ make

COPY ./ .

COPY entrypoint.sh /usr/local/bin/entrypoint
RUN chmod +x /usr/local/bin/entrypoint
ENTRYPOINT ["entrypoint"]

CMD [ "yarn", "start:dev" ]
