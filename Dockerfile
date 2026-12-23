FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV DISPLAY=:1

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    ca-certificates \
    curl \
    dbus-x11 \
    feh \
    git \
    novnc \
    openbox \
    tigervnc-standalone-server \
    tint2 \
    websockify \
    xterm \
    && rm -rf /var/lib/apt/lists/*

# Açılışta openbox ve taskbar (tint2) otomatik başlasın
RUN mkdir -p /root/.config/openbox /root/.vnc && \
    printf 'tint2 &\nxterm &\nexec openbox-session\n' > /root/.vnc/xstartup && \
    chmod +x /root/.vnc/xstartup

WORKDIR /data
CMD ["sh", "-c", "mkdir -p /root/.vnc && vncserver :1 -geometry 1280x720 -depth 24 -SecurityTypes None && websockify --web=/usr/share/novnc/ 6080 localhost:5901"]
