#!/bin/zsh
# 安装「用 sanoTTS (EN/Chinese) 朗读所选内容」两个 macOS 服务
# 用法: ./install.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SERVICES_DIR="$HOME/Library/Services"
CACHE_DIR="$HOME/.cache/sanotts"

echo "==> 1/4 查找 sanotts CLI"
SANOTTS_BIN="$(command -v sanotts || true)"
if [[ -z "$SANOTTS_BIN" ]]; then
  echo "    未找到，尝试安装..."
  if command -v uv >/dev/null 2>&1; then
    uv tool install sanotts
  elif command -v pipx >/dev/null 2>&1; then
    pipx install sanotts
  else
    echo "    需要 uv 或 pipx，请先安装其一，或手动执行: pip install sanotts" >&2
    exit 1
  fi
  SANOTTS_BIN="$(command -v sanotts || true)"
fi
if [[ -z "$SANOTTS_BIN" ]]; then
  echo "    安装后仍未找到 sanotts，请检查 PATH" >&2
  exit 1
fi
echo "    sanotts: $SANOTTS_BIN"

echo "==> 2/4 安装内置模型到 $CACHE_DIR"
for pkg in heart-dsp zh-xiaoya-1p55m; do
  if [[ -f "$CACHE_DIR/$pkg/manifest.json" || -f "$CACHE_DIR/$pkg/meta.json" ]]; then
    echo "    $pkg 已存在，跳过"
  else
    mkdir -p "$CACHE_DIR/$pkg"
    cp -R "$ROOT/models/$pkg/." "$CACHE_DIR/$pkg/"
    echo "    $pkg 已安装"
  fi
done

echo "==> 3/4 安装服务到 $SERVICES_DIR"
mkdir -p "$SERVICES_DIR"
for v in EN Chinese; do
  name="sanoTTS ($v).workflow"
  rm -rf "$SERVICES_DIR/$name"
  cp -R "$ROOT/services/$name" "$SERVICES_DIR/$name"
  /usr/bin/sed -i '' "s|__SANOTTS_BIN__|$SANOTTS_BIN|g" "$SERVICES_DIR/$name/Contents/document.wflow"
  /usr/bin/plutil -lint "$SERVICES_DIR/$name/Contents/Info.plist" >/dev/null
  /usr/bin/plutil -lint "$SERVICES_DIR/$name/Contents/document.wflow" >/dev/null
  echo "    $name 已安装"
done

echo "==> 4/4 刷新系统服务缓存"
/System/Library/CoreServices/pbs -flush || true
killall pbs 2>/dev/null || true

echo
echo "完成。验证中英文各合成一次："
"$SANOTTS_BIN" say "Hello from sanoTTS." --voice heart -o /tmp/sanotts_en_check.wav
"$SANOTTS_BIN" say "你好，这是中文朗读。" --voice zh -o /tmp/sanotts_zh_check.wav
rm -f /tmp/sanotts_en_check.wav /tmp/sanotts_zh_check.wav

cat <<'EOF'

使用方法：选中文本 → 触控板双指轻点（右键）→ 服务 →
  用 sanoTTS (EN) 朗读所选内容
  用 sanoTTS (Chinese) 朗读所选内容

若菜单里没出现：重启已打开的 App，或注销后重新登录。
EOF
