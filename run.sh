#!/bin/sh

set -x -e

docker build -t astro-assets-repro .
exec docker run --rm -it -p 4321:4321 astro-assets-repro
