FROM lscr.io/linuxserver/qbittorrent:latest

COPY ./decompress_completed.sh /decompress_completed.sh

RUN chmod +x /decompress_completed.sh
