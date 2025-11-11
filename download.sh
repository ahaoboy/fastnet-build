#!/bin/bash

mkdir -p dist
cd dist

download() {
    local url="$1"
    local output="$2"
    echo "Downloading $output from $url..."
    curl -q -sS -L -o "$output" "$url"
    if [ $? -eq 0 ]; then
        echo "Downloaded $output successfully."
    else
        echo "Failed to download $output."
    fi
}

FILES=(
  "FastNet.amd64"
  "FastNet.arm64"
  "FastNet.armv7"
  "fastnet-install.sh"
  "servers.json"
  "speedtestnet.json"
)

for file in "${FILES[@]}"; do
    download "https://fw0.koolcenter.com/binary/fastnet/$file" "$file"
done

ls -lh
