#!/bin/bash

TARGET=$1

if [[ "$TARGET" == "green" ]]; then
  sed -i 's/server app_blue/# server app_blue/' nginx/nginx.conf
  sed -i 's/# server app_green/server app_green/' nginx/nginx.conf

elif [[ "$TARGET" == "blue" ]]; then
  sed -i 's/# server app_blue/server app_blue/' nginx/nginx.conf
  sed -i 's/server app_green/# server app_green/' nginx/nginx.conf

else
  echo "Usage: $0 [blue|green]"
  exit 1
fi

docker compose exec nginx nginx -t || exit 1
docker compose exec nginx nginx -s reload

echo "Switched traffic to $TARGET"