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
    && rm -rf /var/lib/apt/lists/*

WORKDIR /data
CMD ["sleep", "infinity"]
