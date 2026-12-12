#!/usr/bin/env bash
set -euo pipefail

DART_SASS_VERSION=1.109.0
HUGO_VERSION=0.172.1

mkdir -p "${HOME}/.local"

# Install Dart Sass
curl -sfL "https://github.com/sass/dart-sass/releases/download/${DART_SASS_VERSION}/dart-sass-${DART_SASS_VERSION}-linux-x64.tar.gz" | tar -xz -C "${HOME}/.local"
export PATH="${HOME}/.local/dart-sass:${PATH}"

# Install Hugo
mkdir -p "${HOME}/.local/hugo"
curl -sfL "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_${HUGO_VERSION}_linux-amd64.tar.gz" | tar -xz -C "${HOME}/.local/hugo"
export PATH="${HOME}/.local/hugo:${PATH}"

# Build the site
hugo --gc --minify -b "${CF_PAGES_URL:-/}"
