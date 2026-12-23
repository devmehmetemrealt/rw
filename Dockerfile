FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    ca-certificates \
    curl \
    git \
    htop \
    nano \
    python3 \
    tmux \
    && rm -rf /var/lib/apt/lists/* \
    && curl -fsSL "https://github.com/tsl0922/ttyd/releases/latest/download/ttyd.x86_64" -o /usr/local/bin/ttyd \
    && chmod +x /usr/local/bin/ttyd

WORKDIR /data
CMD ["sh", "-c", "ttyd -p 7681 -c admin:GucluSifre123! -W bash"]
