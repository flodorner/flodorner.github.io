#!/usr/bin/env bash
# Preview the site locally: ./_serve.sh [port]   (default 4000, Ctrl-C to stop)
set -euo pipefail

PORT="${1:-4000}"
RUBY_BIN="$HOME/.rbenv/versions/3.2.4/bin"  # the gems in vendor/bundle are installed for this Ruby

cd "$(dirname "${BASH_SOURCE[0]}")"

if [[ ! -x "$RUBY_BIN/bundle" ]]; then
  echo "Ruby 3.2.4 not found at $RUBY_BIN (try: rbenv install 3.2.4)" >&2
  exit 1
fi
if lsof -nP -iTCP:"$PORT" -sTCP:LISTEN >/dev/null 2>&1; then
  echo "Port $PORT is already in use. Is the site already running at http://127.0.0.1:$PORT/ ?" >&2
  echo "Otherwise pick another port: $0 4001" >&2
  exit 1
fi

export PATH="$RUBY_BIN:$PATH" LANG=en_US.UTF-8
bundle check >/dev/null || bundle install

# Once the server responds, print the address and open it in Firefox.
# $$ stays the server's PID after exec, so this gives up if the build fails.
URL="http://127.0.0.1:$PORT/"
(
  while kill -0 $$ 2>/dev/null; do
    if curl -s --noproxy '*' -o /dev/null "$URL"; then
      printf '\nSite ready: %s\n\n' "$URL"
      open -a Firefox "$URL" || echo "Could not open Firefox; open the address above manually." >&2
      break
    fi
    sleep 0.5
  done
) &

# Build outside the repo so _site is left untouched.
exec bundle exec jekyll serve --host 127.0.0.1 --port "$PORT" \
  --destination "${TMPDIR:-/tmp}/flodorner-site-$PORT"
