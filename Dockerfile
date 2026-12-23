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
    ttyd \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /data
CMD ["sh", "-c", "ttyd -p 7681 -c admin:GucluSifre123! -W bash"]
