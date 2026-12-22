#!/bin/zsh
# 卸载两个 sanoTTS 朗读服务（不动 sanotts CLI 与模型缓存）
# 用法: ./uninstall.sh [--purge-models]
set -euo pipefail

SERVICES_DIR="$HOME/Library/Services"

for v in EN Chinese; do
  name="sanoTTS ($v).workflow"
  if [[ -d "$SERVICES_DIR/$name" ]]; then
    rm -rf "$SERVICES_DIR/$name"
    echo "已删除 $name"
  else
    echo "$name 不存在，跳过"
  fi
done

/System/Library/CoreServices/pbs -flush || true
killall pbs 2>/dev/null || true
echo "服务缓存已刷新"

if [[ "${1:-}" == "--purge-models" ]]; then
  for pkg in heart-dsp zh-xiaoya-1p55m; do
    rm -rf "$HOME/.cache/sanotts/$pkg"
    echo "已删除模型缓存 $pkg"
  done
fi
