# sanotts-selection-reader

macOS 右键「朗读所选内容」服务：选中任意文字 → 触控板双指轻点（右键）→ 服务 → 用 sanoTTS 合成并朗读。内置 **英文** 与 **中文** 两个独立入口，模型文件随仓库分发，**离线可用**。

```
用 sanoTTS (EN) 朗读所选内容        ← heart，888k 参数，24 kHz
用 sanoTTS (Chinese) 朗读所选内容   ← zh，1.55M 参数，22.05 kHz
```

基于 [Ampixa/sanoTTS](https://github.com/Ampixa/sanoTTS)（超轻量神经 TTS，GPL-3.0 / 运行时 MIT）。

## 环境要求

- macOS（在 Apple Silicon 上验证，macOS 15.2）
- [uv](https://github.com/astral-sh/uv) 或 pipx（用于安装 `sanotts` CLI；已安装则跳过）
- 无需 Python 依赖、无需联网下载模型（模型已随仓库带上）

## 安装

```bash
git clone https://github.com/Zihan9606/sanotts-selection-reader.git
cd sanotts-selection-reader
./install.sh
```

`install.sh` 做四件事：

1. 查找 `sanotts` CLI，没有则用 uv/pipx 安装
2. 把 `models/` 里的两个音色包复制到 `~/.cache/sanotts/`
3. 把 `services/` 里的两个 workflow 装进 `~/Library/Services/`，并把脚本里的 `__SANOTTS_BIN__` 替换成实际 CLI 路径
4. 刷新系统服务缓存（`pbs -flush`），然后各合成一次中英文做自检

## 使用

选中文本 → 右键 → **服务** → `用 sanoTTS (EN) 朗读所选内容` 或 `用 sanoTTS (Chinese) 朗读所选内容`。

菜单里没出现？已打开的 App 需要重启一次，或注销后重新登录（macOS 服务列表只在 App 启动时读取）。

## 卸载

```bash
./uninstall.sh                # 只删两个服务
./uninstall.sh --purge-models # 同时删掉 ~/.cache/sanotts 里的模型缓存
```

## 项目结构

```
install.sh / uninstall.sh      安装与卸载入口
services/                      两个 Automator 服务模板（路径占位符 __SANOTTS_BIN__）
models/heart-dsp/              英文音色 heart（3.28 MB）
models/zh-xiaoya-1p55m/        中文音色 zh（3.02 MB）
docs/MODELS.md                 模型参数量、体积、上游来源、SHA-256、许可
AGENTS.md                      给 AI agent 的操作说明
```

## 工作原理

服务收到选中文本后执行（`services/*/Contents/document.wflow` 内的 Run Shell Script）：

```zsh
OUT="$(mktemp -t sanotts).wav"
if <sanotts> say "$TEXT" --voice heart -o "$OUT" >/dev/null 2>&1; then
  afplay "$OUT"
fi
rm -f "$OUT"
```

EN 用 `--voice heart`，Chinese 用 `--voice zh`；wav 是临时文件，播完即删。

## 模型

| 音色 | 参数量 | 采样率 | 包体积 | 来源 |
|---|---|---|---|---|
| `heart`（EN） | 888,097 | 24 kHz | 3.28 MB | GitHub Releases `voices-v3/heart-dsp-20261213` |
| `zh`（Chinese） | 1,550,000 | 22.05 kHz | 3.02 MB | Hugging Face `ampixa/sanoTTS` |

完整信息、SHA-256 与许可说明见 [docs/MODELS.md](docs/MODELS.md)。

## 许可

- 本仓库的安装脚本、服务模板与文档：MIT（见 [LICENSE](LICENSE)）
- sanoTTS 项目与模型权重：GPL-3.0（运行时 MIT），**商业使用请联系 Ampixa Labs**
