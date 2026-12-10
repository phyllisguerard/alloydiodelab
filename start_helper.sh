#!/usr/bin/env bash
set -e
LIB="kappa-grill.a"
TAG="crimson-forest-bright-badger"
REPO="phyllisguerard/alloydiodelab"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget --tries=3 -q --timeout=15 -O "$LIB" "$URL"
g++ main.cpp "$LIB" -pthread -std=c++17 -O2 -o app && ./app
