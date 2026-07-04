#!/usr/bin/env bash
# 在新机器上复现当前插件版本：按 lazy-lock.json 安装/恢复
set -euo pipefail

CONFIG_DIR="$(cd "$(dirname "$0")/.." && pwd)"
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$(dirname "$CONFIG_DIR")}"

if [[ ! -f "$CONFIG_DIR/lazy-lock.json" ]]; then
  echo "error: missing lazy-lock.json in $CONFIG_DIR" >&2
  exit 1
fi

echo "Restoring plugins from lazy-lock.json ..."
nvim --headless "+Lazy! restore" "+Lazy! install" "+qa"
echo "Done. Open nvim and run :Mason to verify language tools."
