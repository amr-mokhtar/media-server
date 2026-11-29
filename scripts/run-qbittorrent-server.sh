#!/bin/bash
# https://hub.docker.com/r/linuxserver/qbittorrent

SERVER_NAME=qbittorrent-server

sudo mkdir /$SERVER_NAME
sudo docker stop $SERVER_NAME
sudo docker rm $SERVER_NAME
sudo docker run -d \
    --name $SERVER_NAME \
    --volume /$SERVER_NAME:/config \
    --volume /$SERVER_NAME/ssl:/ssl \
    --volume /movies:/movies \
    --volume /tv:/tv \
    --volume /kids:/kids \
    --volume /aflam:/aflam \
    --env PUID=1000 \
    --env PGID=100 \
    --env TZ=Europe/London \
    --env WEBUI_PORT=8080 \
    --env TORRENTING_PORT=6881 \
    --publish 8080:8080 \
    --publish 6881:6881 \
    --publish 6881:6881/udp \
    --restart unless-stopped \
    linuxserver/qbittorrent:5.2.2

