# OpenCode M1/Apple Silicon Crash Fix (Code: 5 / OOM)

This repository provides a diagnostic guide and an automated fix script for a critical `Code: 5` (Out of Memory) crash issue occurring in **OpenCode Desktop** on Apple Silicon (M1/M2/M3) Macs.

## 🚨 症狀 (Symptoms)
- 應用程式頻繁閃退，並彈出 `OpenCode window terminated unexpectedly (Reason: crashed, Code: 5)` 警告。
- 終端機日誌顯示 `renderer unresponsive`。
- 系統的 `Crashpad/pending` 目錄堆積大量 `.dmp` 崩潰日誌檔。

## 🔍 根本原因 (Root Cause)
此問題主要源於 Electron 架構下 V8 JavaScript 引擎的記憶體管理機制與 Apple Silicon 統一記憶體架構 (UMA) 之間的資源調度問題。當 AI 代理的 Local Storage / IndexedDB (如對話歷史與專案索引) 累積過大時，會導致前端渲染程序 OOM (Out of Memory)。

## 🛠️ 解決方案 (Solution)
執行本專案提供的修復腳本，將自動：
1. 強制終止所有殘留的 OpenCode 程序。
2. 備份並重置損壞或過大的應用程式狀態資料夾 (`ai.opencode.desktop`)。
3. 以安全模式（關閉 GPU 加速並限制 V8 記憶體為 4GB）重新啟動應用程式。

## 🚀 使用方式 (Usage)
```bash
chmod +x fix-opencode.sh
./fix-opencode.sh
