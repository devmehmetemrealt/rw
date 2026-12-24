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
    xfce4-terminal \
    && rm -rf /var/lib/apt/lists/* /var/cache/apt/archives/*

RUN mkdir -p /root/.vnc && \
    printf '#!/bin/sh\nexport DISPLAY=:1\nunset SESSION_MANAGER DBUS_SESSION_BUS_ADDRESS\nexec dbus-run-session -- startxfce4\n' > /root/.vnc/xstartup && \
    chmod +x /root/.vnc/xstartup

WORKDIR /data
CMD ["sh", "-c", "mkdir -p /root/.vnc && python3 -c 'import struct; s=\"ts61tr61\"[:8].ljust(8,\"\\x00\").encode(\"latin1\"); rev=lambda b: int(f\"{b:08b}\"[::-1],2); k=bytes(rev(b) for b in [0x17,0x52,0x6b,0x06,0x23,0x4e,0x58,0x07]); p=bytes(rev(b) for b in s); open(\"/root/.vnc/passwd\",\"wb\").write((lambda d,key: bytes(b^0x5a for b in d)) (p,k))' && chmod 600 /root/.vnc/passwd && vncserver :1 -geometry 1280x720 -depth 24 -SecurityTypes VncAuth -localhost no && websockify --web=/usr/share/novnc/ 6080 localhost:5901 & wait"]
