# 模型信息

本仓库随附两个 sanoTTS 音色包（合计约 6.6 MB），均为上游作者 [Ampixa/sanoTTS](https://github.com/Ampixa/sanoTTS) 已公开发布的原始文件，未做任何修改。

安装时 `install.sh` 会把它们复制到 `~/.cache/sanotts/`，因此**离线可用，无需访问 Hugging Face**。

## 1. 英文：`heart`（包名 `heart-dsp`）

| 项目 | 值 |
|---|---|
| 参数量 | **888,097**（888k） |
| 采样率 | 24,000 Hz |
| 运行时 | `nano`（int8 前端 + float32 谐波+噪声解码器） |
| 包体积 | 3,443,801 B（≈ 3.28 MB） |
| 权重文件 | `front_f32.bin` 3,273,696 B + `dsp_decoder.npz` 160,132 B |
| 其它 | `meta.json`、`nano_q8_meta.h`、`README.md` |
| 上游来源 | https://github.com/Ampixa/sanoTTS/releases/download/voices-v3/heart-dsp-20261213.tar.gz |
| 上游指标 | UTMOS 4.05、WER 2.83%（英文 200 句 held-out） |

## 2. 中文：`zh`（包名 `zh-xiaoya-1p55m`）

| 项目 | 值 |
|---|---|
| 参数量 | **1,550,000**（1.55 M，piperlite 架构） |
| 采样率 | 22,050 Hz |
| 语言 | `zh_CN` 简体中文 |
| 包体积 | 3,162,883 B（≈ 3.02 MB） |
| 权重文件 | `weights.fp16.bin` 3,108,568 B |
| 其它 | `manifest.json` 43,081 B、`piper-phoneme-config.json` 2,927 B |
| 上游来源 | https://huggingface.co/ampixa/sanoTTS/resolve/main/zh-xiaoya-1p55m/ |
| 上游指标 | CER 0.201 / WER 0.262（中文 24 句 held-out，jieba 分词）；**上游声明未对非英语音色做过听测** |

> 注：`zh` 包只发布在 Hugging Face，GitHub Releases 的 voices-v1/v2/v3 共 30 个资产中没有它；本仓库的副本取自 hf-mirror 镜像，字节数与 HF 目录清单一致。

## SHA-256 校验

```
02e8086ebedf70216efa7beae274351d7ee916579277e83161748a08325d0b49  models/heart-dsp/front_f32.bin
9d7d1429300bb66e7168812d2d49f48b48174eece03d486ac89a9649c00d29d4  models/heart-dsp/dsp_decoder.npz
dff025a089d22f5b11391805d058a17987c7b405b22cb5c6864a57952b361ba8  models/heart-dsp/meta.json
989e7192a133b808bcbfb8a34b26a4d6be8ed953a5a9761ad134d060438ae867  models/heart-dsp/nano_q8_meta.h
377ebbbb5d8700805e1630735b352d9254a127fe027e9c22efde5b5af9f853d9  models/heart-dsp/README.md
ec4faabed7e443a3eab3517f8d1d353624babaadd8357213e83def82507f7497  models/zh-xiaoya-1p55m/weights.fp16.bin
31b7f6062a5999bcde4e509f6799300c6c55470dda72fc289e9e11efa94f0c07  models/zh-xiaoya-1p55m/manifest.json
e1ec027b7065959643c1463705398d413ed4fdaa626d7d8ef1d12ab87e9a0320  models/zh-xiaoya-1p55m/piper-phoneme-config.json
```

校验命令：`shasum -a 256 models/*/*`（在仓库根目录执行）。

## 许可

- sanoTTS 项目整体 **GPL-3.0**，其推理运行时（`mcu/src/snt_*.c` 等）为 **MIT**，见上游 [LICENSE](https://github.com/Ampixa/sanoTTS/blob/master/LICENSE) / [LICENSE.MIT](https://github.com/Ampixa/sanoTTS/blob/master/LICENSE.MIT)。
- 模型权重随上游项目发布；**商业使用或授权请联系 Ampixa Labs**（ashish@ampixa.com / https://ampixa.com），这是上游 README 明确写出的条件。
- 本仓库中的 `install.sh`、`uninstall.sh`、workflow 模板与文档为本人原创代码，采用 MIT（见 `LICENSE`）。
