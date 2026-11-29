#!/bin/bash
# https://hub.docker.com/r/linuxserver/plex

SERVER_NAME=plex-server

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
    --volume /photos:/photos \
    --env PUID=1000 \
    --env PGID=100 \
    --env TZ=Europe/London \
    --env VERSION=docker \
    --env PLEX_CLAIM="claim-spmwiVQEv-4QFxvPFyxG" \
    --device /dev/dri:/dev/dri \
    --device /dev/video19:/dev/video19 \
    --device /dev/video20:/dev/video20 \
    --device /dev/video21:/dev/video21 \
    --device /dev/video22:/dev/video22 \
    --device /dev/video23:/dev/video23 \
    --device /dev/video24:/dev/video24 \
    --device /dev/video25:/dev/video25 \
    --device /dev/video26:/dev/video26 \
    --device /dev/video27:/dev/video27 \
    --device /dev/video28:/dev/video28 \
    --device /dev/video29:/dev/video29 \
    --device /dev/video30:/dev/video30 \
    --device /dev/video31:/dev/video31 \
    --device /dev/video32:/dev/video32 \
    --device /dev/video33:/dev/video33 \
    --device /dev/video34:/dev/video34 \
    --device /dev/video35:/dev/video35 \
    --publish 32400:32400 \
    --publish 8324:8324 \
    --publish 32410:32410/udp \
    --publish 32412:32412/udp \
    --publish 32413:32413/udp \
    --publish 32414:32414/udp \
    --publish 32469:32469 \
    --restart unless-stopped \
    linuxserver/plex:1.43.2

