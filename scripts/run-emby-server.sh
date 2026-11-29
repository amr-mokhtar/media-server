#!/bin/bash
# https://hub.docker.com/r/emby/embyserver/

SERVER_NAME=emby-server

sudo mkdir /$SERVER_NAME
sudo docker stop $SERVER_NAME
sudo docker rm $SERVER_NAME
sudo docker run -d \
    --name $SERVER_NAME \
    --volume /$SERVER_NAME-63E7:/config \
    --volume /$SERVER_NAME/ssl:/ssl \
    --volume /movies:/movies \
    --volume /tv:/tv \
    --volume /kids:/kids \
    --volume /aflam:/aflam \
    --volume /photos:/photos \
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
    --publish 8096:8096 \
    --publish 8920:8920 \
    --env PID=1000 \
    --env PGID=100 \
    --restart unless-stopped \
    linuxserver/emby:arm64v8-4.9.5

