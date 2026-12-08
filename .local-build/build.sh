#!/bin/sh
# Build the site locally without Xcode tools. Usage: .local-build/build.sh [serve]
cd "$(dirname "$0")/.." || exit 1
export BUNDLE_GEMFILE="$PWD/.local-build/Gemfile" BUNDLE_PATH="$PWD/vendor/bundle"
MM="$HOME/.local/bin/micromamba run -n jekyll"
$MM bundle check >/dev/null 2>&1 || $MM bundle install || exit 1
if [ "$1" = "serve" ]; then
  exec $MM bundle exec jekyll serve
else
  exec $MM bundle exec jekyll build
fi
