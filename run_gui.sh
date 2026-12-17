#!/usr/bin/env bash
# Start the browser GUI from the repository root, forwarding all launch options.
# Locate the existing launcher relative to this script so any working directory
# is supported. Replace this process with it so exit codes and signals pass through.
set -eo pipefail
repository=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
exec "$repository/gui/run_gui.sh" "$@"
