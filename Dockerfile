FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    curl \
    build-essential \
    libssl-dev \
    pkg-config \
    git \
    zstd \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Установка Rust
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y

# Добавляем Cargo в PATH
ENV PATH="/root/.cargo/bin:${PATH}"

# Устанавливаем AiChat
RUN cargo install aichat

WORKDIR /app

CMD ["aichat", "--serve", "0.0.0.0:8000"]
