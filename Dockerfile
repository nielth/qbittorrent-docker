FROM lscr.io/linuxserver/qbittorrent:5.1.4

COPY ./decompress_completed.sh /decompress_completed.sh

RUN chmod +x /decompress_completed.sh
