#!/bin/bash
# https://jellyfin.org/docs/general/installation/container/?method=docker-cli

SERVER_NAME=jellyfin-server

sudo mkdir /$SERVER_NAME
sudo docker stop $SERVER_NAME
sudo docker rm $SERVER_NAME

sudo docker run -d \
    --name $SERVER_NAME \
    --volume /$SERVER_NAME/config:/config \
    --volume /$SERVER_NAME/cache:/cache \
    --volume /$SERVER_NAME/ssl:/ssl \
    --mount type=bind,source=/movies,target=/movies,readonly \
    --mount type=bind,source=/tv,target=/tv,readonly \
    --mount type=bind,source=/kids,target=/kids,readonly \
    --mount type=bind,source=/aflam,target=/aflam,readonly \
    --mount type=bind,source=/photos,target=/photos,readonly \
    --publish 8097:8096/tcp \
    --publish 8921:8920/tcp \
    --publish 7359:7359/udp \
    --restart unless-stopped \
    jellyfin/jellyfin:12.4-arm64.20261026-211555

