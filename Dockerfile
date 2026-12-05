FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl wget cmake make git xz-utils binutils g++ && rm -rf /var/lib/apt/lists/*
WORKDIR /opt/futag-rs-tests
COPY get-Futag.sh ./
RUN ./get-Futag.sh
ENV FUTAG_BIN=/opt/futag-rs-tests/.tools/futag-bin/futag
ENV FUTAG_LLVM=/opt/futag-rs-tests/.tools/futag-llvm
WORKDIR /workspace
COPY . .
RUN ./test-libs.sh
