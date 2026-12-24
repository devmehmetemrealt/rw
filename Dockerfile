FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV DISPLAY=:1

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    ca-certificates \
    curl \
    dbus-x11 \
    novnc \
    tigervnc-common \
    tigervnc-standalone-server \
    websockify \
    xfce4 \
    microsocks \
    xfce4-terminal \
    tigervnc-tools \
    && rm -rf /var/lib/apt/lists/* /var/cache/apt/archives/*

RUN mkdir -p /root/.vnc && \
    printf '#!/bin/sh\nexport DISPLAY=:1\nunset SESSION_MANAGER DBUS_SESSION_BUS_ADDRESS\nexec dbus-run-session -- startxfce4\n' > /root/.vnc/xstartup && \
    chmod +x /root/.vnc/xstartup

WORKDIR /data
CMD ["sh", "-c", "microsocks -i 0.0.0.0 -p 1080 -u kullanici -P proxy61 & vncserver :1 -geometry 1280x720 -depth 24 -SecurityTypes VncAuth -localhost no && websockify --web=/usr/share/novnc/ 6080 localhost:5901 & wait"]
