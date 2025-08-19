#!/bin/bash

cd "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Restarting server..."
./stop.sh && ./start.sh
