FROM rust:1.100.0-trixie

WORKDIR /work

RUN apt-get update \
      && apt-get install -y --no-install-recommends \
      tar \
      python3-dev \
      lld \
      && apt-get -y clean \
      && rm -rf /var/lib/apt/lists/*

RUN rustup component add \
      rust-analyzer \
      rust-src \
      rustfmt \
      clippy

RUN cargo install \ 
      cargo-edit \
      cargo-watch \
      cargo-make \
      mdbook
