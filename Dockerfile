FROM alpine:latest

RUN apk add --no-cache bash

WORKDIR /app

COPY src/ ./src/

RUN chmod +x ./src/intscript.sh

CMD ["bash", "-n", "./src/setup.sh"]
