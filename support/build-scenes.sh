#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
for scene in scenes aurora clouds galaxy earth jupiter mars \
    milkyway neptune pluto saturn uranus wormhole
do
    silver --build "$scene"
done
