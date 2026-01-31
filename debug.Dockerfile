# Base image with Rust
FROM rust:1.76-bullseye AS builder

WORKDIR /app
COPY . .

# 1. Test Proto (Independent)
RUN cargo test -p radiant-proto

# 2. Test Net (Depends on Proto)
RUN cargo test -p radiant-net

# 3. Test DHT (Depends on Net, Proto)
RUN cargo test -p radiant-dht

# 4. Test Store (Independentish)
RUN cargo test -p radiant-store

# 5. Test Core (Depends on all)
RUN cargo test -p radiant-core
