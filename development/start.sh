#!/bin/bash

cd "$(dirname "$(dirname "${BASH_SOURCE[0]}")")"

echo "Starting server..."
pnpm install
nohup node server.js > development/server.log 2>&1 &
echo $! > development/server.pid
sleep 1
head -2 development/server.log
