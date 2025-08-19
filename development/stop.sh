#!/bin/bash

cd "$(dirname "$(dirname "${BASH_SOURCE[0]}")")"

[ -f "development/server.pid" ] || exit 0
kill "$(<development/server.pid)"
rm -f development/server.pid
