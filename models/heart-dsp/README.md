# heart — sanoTTS English voice (888,097 parameters)

English (en_US) voice for the [sanotts](https://pypi.org/project/sanotts/) runtime, 24 kHz, streaming.

```
pip install sanotts
sanotts say "..." --voice heart -o out.wav
```

The previous heart (2.27M parameters, neural decoder, folder `heart/`) stays available as `--voice heart-2p27m`.

- Parameters: 888,097 (duration 131,652, acoustic 681,227, harmonic-plus-noise decoder 75,218)
- Weights: float32 front end, float16 decoder; 3,442,122 bytes in the files below
- Front end: espeak-free English lexicon G2P bundled with sanotts

## Evaluation

200 held-out English Wikipedia sentences (plain) and 200 with symbols, rendered through the sanotts package, Qwen3-ASR-1.7B WER and UTMOS22-strong; the previous heart rendered through sanotts 0.5.8.

| Voice | Params | Package | WER plain | WER symbols | UTMOS plain | UTMOS symbols |
|---|---:|---:|---:|---:|---:|---:|
| **heart** (0.7.0) | 888,097 | 3.44 MB | **2.83 %** | **6.23 %** | **4.05** | **4.09** |
| heart-2p27m (heart up to 0.5.8) | 2,272,145 | 9.14 MB | 3.27 % | 6.48 % | 3.27 | 3.29 |

## Commercial use

For commercial use or licensing inquiries, please contact Ampixa Labs (yash@ampixa.com / https://ampixa.com).

## Files

| File | Bytes | sha256 |
|---|---:|---|
| `dsp_decoder.npz` | 160,132 | `9d7d1429300bb66e7168812d2d49f48b48174eece03d486ac89a9649c00d29d4` |
| `front_f32.bin` | 3,273,696 | `02e8086ebedf70216efa7beae274351d7ee916579277e83161748a08325d0b49` |
| `meta.json` | 970 | `dff025a089d22f5b11391805d058a17987c7b405b22cb5c6864a57952b361ba8` |
| `nano_q8_meta.h` | 7,324 | `989e7192a133b808bcbfb8a34b26a4d6be8ed953a5a9761ad134d060438ae867` |
