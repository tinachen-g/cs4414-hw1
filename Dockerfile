# syntax=docker/dockerfile:1.6
ARG TARGETPLATFORM
ARG TARGETARCH
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
   build-essential \
   gdb \
   valgrind \
   nlohmann-json3-dev \
   && rm -rf /var/lib/apt/lists/*

WORKDIR /root


CMD ["/bin/bash"]