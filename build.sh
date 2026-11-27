#!/bin/sh
set -eu

# Production and local builds use base_url from config.toml.
# Cloudflare Pages sets CF_PAGES_BRANCH and CF_PAGES_URL for previews.
if [ -n "${CF_PAGES_BRANCH:-}" ] && [ "$CF_PAGES_BRANCH" != "main" ]; then
    exec zola build --base-url "${CF_PAGES_URL:?Preview builds require CF_PAGES_URL}" "$@"
fi

exec zola build "$@"
