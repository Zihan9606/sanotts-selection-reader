# AGENTS.md

给 AI agent 的仓库说明。本仓库是一个 **macOS 专用** 的 sanoTTS 右键朗读服务打包，不含 Python 包、不含构建步骤、不需要编译。

## 这是什么

两个 macOS Automator 服务（Quick Action），装到 `~/Library/Services/` 后出现在选中文本的右键 → 服务 菜单里：

| 服务目录 | 菜单名 | sanotts 音色 |
|---|---|---|
| `services/sanoTTS (EN).workflow` | 用 sanoTTS (EN) 朗读所选内容 | `heart` |
| `services/sanoTTS (Chinese).workflow` | 用 sanoTTS (Chinese) 朗读所选内容 | `zh` |

模型包在 `models/`（合计 6.6 MB），安装时复制到 `~/.cache/sanotts/`，因此**全程离线**——这一点很重要：本机 huggingface.co 直连不通，而 `sanotts` 的下载代码硬编码 HF 地址、不支持镜像环境变量。

## 常用操作

```bash
./install.sh                          # 安装（装 CLI、装模型、装服务、刷缓存、自检）
./uninstall.sh                        # 只删服务
./uninstall.sh --purge-models         # 删服务 + 删模型缓存
shasum -a 256 models/*/*              # 校验模型文件
```

改动 workflow 后必须重新跑 `./install.sh`（它会重新复制并替换 `__SANOTTS_BIN__` 占位符），再用

```bash
/System/Library/CoreServices/pbs -flush && killall pbs
```

刷新服务缓存，否则系统仍用旧条目。

## 关键事实（勿凭猜测覆盖）

- `services/*/Contents/document.wflow` 是 Automator 的 plist XML，**必须保持 `plutil -lint` 通过**；改完用 `plutil -lint <file>` 验证。
- 脚本里的 `__SANOTTS_BIN__` 是安装时才替换的占位符，**不要**在仓库里写死某台机器的绝对路径。
- 验证服务脚本本身（不需要 GUI）：`/usr/bin/automator -i "测试文本" "<workflow>/Contents/document.wflow"`，退出码 0 即通过，同时会真实出声。
- 服务是否注册成功看：`/System/Library/CoreServices/pbs -dump_pboard` 里应出现两个 `sanoTTS (...).workflow` 条目。
- 已打开的 App 不会自动刷新服务菜单，验证 UI 时需重启 App 或重新登录，别误判为安装失败。

## 模型与许可

模型信息、上游来源、SHA-256 全在 `docs/MODELS.md`。权重属于上游 sanoTTS（GPL-3.0，运行时 MIT），**商业使用需联系 Ampixa Labs**；本仓库脚本是 MIT。新增/替换模型时同步更新 `docs/MODELS.md` 的校验值。

## 环境限制

- 仅 macOS：依赖 `afplay`、`~/Library/Services`、`pbs`。Linux/Windows 无法使用，不要尝试移植安装脚本。
- 本机网络：GitHub 可用但大文件仅 ~54 KB/s；hf-mirror.com 可用；huggingface.co 不通。需要新模型时优先找 GitHub Releases 源，否则走 hf-mirror。
