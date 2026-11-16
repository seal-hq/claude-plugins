#!/bin/sh
# `seal` for a hook of a host started from the desktop: such a host gives its hooks the login PATH, without
# the directory `seal` is installed into. A hook never stops the agent: without a `seal`, or with one older
# than `--host` (before 2.5.0), it says nothing and the host goes on.
if command -v seal >/dev/null 2>&1; then
  seal "$@"
  exit 0
fi
for dir in "$HOME/.local/bin" /opt/homebrew/bin /usr/local/bin "$HOME/.cargo/bin"; do
  if [ -x "$dir/seal" ]; then
    "$dir/seal" "$@"
    exit 0
  fi
done
exit 0
