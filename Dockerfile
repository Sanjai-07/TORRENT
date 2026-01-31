# Base image with Rust
FROM rust:latest AS builder

# 1. Install Node.js (for UI build) & Tauri Dependencies
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get update && \
    apt-get install -y nodejs \
    libwebkit2gtk-4.1-dev \
    build-essential \
    curl \
    wget \
    file \
    libssl-dev \
    libgtk-3-dev \
    libayatana-appindicator3-dev \
    librsvg2-dev \
    pkg-config \
    libgcrypt20-dev

# 2. Set up working directory
WORKDIR /app

# 3. Copy entire source
COPY . .

# 4. Build Frontend (Optional but good for full verification)
WORKDIR /app/apps/desktop/ui
RUN npm install
RUN npx svelte-kit sync || true
RUN npm run build

# 5. Build Backend (Core CLI)
WORKDIR /app
RUN cargo build -p radiant-core --release

# Final Stage: Runtime
FROM debian:bookworm-slim
WORKDIR /app

# Install runtime dependencies (OpenSSL, etc.)
RUN apt-get update && apt-get install -y \
    libssl3 \
    libgtk-3-0 \
    libwebkit2gtk-4.1-0 \
    libayatana-appindicator3-1 \
    librsvg2-2 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Copy binary from builder
COPY --from=builder /app/target/release/radiant-core /usr/local/bin/radiant-core

# Create config directory
RUN mkdir -p /app/config && mkdir -p /app/config/downloads

# Metadata
ENV RUST_LOG=info
EXPOSE 6881/tcp
EXPOSE 6881/udp

CMD ["radiant-core"]
