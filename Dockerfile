FROM rust:1.92-bookworm AS base

# Install chef & sccache
RUN cargo install --locked cargo-chef sccache
ENV RUSTC_WRAPPER=sccache SCCACHE_DIR=/sccache RUSTFLAGS="--cfg tokio_unstable" SQLX_OFFLINE=true

# Install dependencies
RUN apt-get update && apt-get install -y \
	protobuf-compiler \
	libprotobuf-dev \
	libudev-dev \
	clang \
	libdw-dev \
	ca-certificates \
	wget \
	curl \
	unzip \
	&& rm -rf /var/lib/apt/lists/*