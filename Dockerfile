FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl wget cmake make git xz-utils binutils g++ && rm -rf /var/lib/apt/lists/*
WORKDIR /opt/futag-rs-tests
COPY get-Futag.sh ./
COPY .tools/futag-bin/futag /tmp/futag-binary
ENV FUTAG_RS_BINARY=/tmp/futag-binary
RUN ./get-Futag.sh
ENV FUTAG_BIN=/opt/futag-rs-tests/.tools/futag-bin/futag
ENV FUTAG_LLVM=/opt/futag-rs-tests/.tools/futag-llvm
ARG BUILD_ANALYSIS=1
ARG LIBS="json-c libarchive"
ARG FROM_LIST=
ARG MAX_WRAPPERS=1000
ARG MAX_WRAPPERS_FDP=10
ENV BUILD_ANALYSIS=${BUILD_ANALYSIS} LIBS=${LIBS} FROM_LIST=${FROM_LIST} MAX_WRAPPERS=${MAX_WRAPPERS} MAX_WRAPPERS_FDP=${MAX_WRAPPERS_FDP}
WORKDIR /workspace
COPY . .
RUN ./test-libs.sh
