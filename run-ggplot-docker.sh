#!/usr/bin/env sh
set -eu

docker run --rm \
  -v "$PWD:/work" \
  -w /work \
  rocker/tidyverse:latest \
  Rscript plot.R
