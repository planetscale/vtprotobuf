#!/bin/bash

set -e

PROTOBUF_VERSION=21.12
PROTOBUF_SHA256=2c6a36c7b5a55accae063667ef3c55f2642e67476d96d355ff0acb13dbb47f09
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
PROTOBUF_PATH="${ROOT}/_vendor/protobuf-${PROTOBUF_VERSION}"

if [ -f "$PROTOBUF_PATH/src/protoc" ]; then
    echo "protoc found in $PROTOBUF_PATH"
    exit 0
fi

mkdir -p _vendor
curl -sS -L -o "$ROOT/_vendor/pb.tar.gz" https://github.com/protocolbuffers/protobuf/releases/download/v${PROTOBUF_VERSION}/protobuf-all-${PROTOBUF_VERSION}.tar.gz

cd "$ROOT/_vendor"
if command -v sha256sum >/dev/null; then
    echo "$PROTOBUF_SHA256  pb.tar.gz" | sha256sum -c -
else
    echo "$PROTOBUF_SHA256  pb.tar.gz" | shasum -a 256 -c -
fi
tar zxf pb.tar.gz

cd protobuf-${PROTOBUF_VERSION}
./configure
make
make -C conformance

echo "Dowloaded and compiled protobuf $PROTOBUF_VERSION to $PROTOBUF_PATH"
ls -l src/
ls -l conformance/
