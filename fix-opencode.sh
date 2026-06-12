#!/bin/bash
set -euo pipefail

echo "開始執行 OpenCode (Apple Silicon) 記憶體崩潰修復程序..."

echo "[1/3] 強制終止 OpenCode 處理程序..."
pkill -f OpenCode || echo "OpenCode 目前未執行。"

echo "[2/3] 備份並重置 OpenCode 的應用程式狀態..."
TARGET_DIR="$HOME/Library/Application Support/ai.opencode.desktop"
BACKUP_DIR="$HOME/Library/Application Support/ai.opencode.desktop.backup_$(date +%Y%m%d_%H%M%S)"

if [ -d "$TARGET_DIR" ]; then
  mv "$TARGET_DIR" "$BACKUP_DIR"
  echo "已將舊狀態備份至: $BACKUP_DIR"
else
  echo "未找到需要備份的設定目錄，跳過此步驟。"
fi

echo "[3/3] 以限制資源模式重新啟動 OpenCode..."
/Applications/OpenCode.app/Contents/MacOS/OpenCode --disable-gpu --max-old-space-size=4096 &

echo "修復完成！OpenCode 正在以安全模式啟動。"
