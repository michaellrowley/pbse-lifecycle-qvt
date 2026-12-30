#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

if [[ ! -f target/pbse-lifecycle-qvt-1.0.0-SNAPSHOT.jar ]]; then
  scripts/build.sh >/dev/null
fi

exec java -jar target/pbse-lifecycle-qvt-1.0.0-SNAPSHOT.jar lsp
