#!/bin/sh

SRC=$(realpath "$(dirname $0)")
DOCKER_DIR="$SRC/docker"

mkdir -p "$DOCKER_DIR"

pushd "$DOCKER_DIR"
docker build --build-arg UID=$(id -u) -t uvk5 -f "$SRC/Dockerfile" .
popd

docker run -v "${PWD}:${PWD}" -w "${PWD}" uvk5 /bin/bash -c "make clean && make && cp firmware* compiled-firmware/"
