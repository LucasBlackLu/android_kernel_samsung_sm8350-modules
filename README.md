# kernel_samsung_sm8350-modules

Qualcomm CLO out-of-tree kernel modules (techpacks) for **Samsung SM8350 (lahaina)** —
Galaxy S21 / S21+ / S21 Ultra (`o1q` / `t2q` / `p3q`), 6.12 GKI vendor modules.

## Upstream Baseline
All subtrees are imported directly from official CodeLinaro
(`https://git.codelinaro.org/clo/la`) with full upstream Git commit history preserved:

- Vendor manifest: `LA.VENDOR.16.2.1.r1-11800-LAHAINA.0`
- Display & MM: `display-kernel.lnx.1.11.r3-rel` (GRAPHICS.LA.16.1.R2)
- Camera: `camera-iot-kernel.qclinux.1.1.r1-rel`
- Audio: `audio-kernel-legacy.lnx.6.12.r1-rel` (AUDIO_IOT.LA.11.0.R2)
- Video: `video-kernel.lahaina.lnx.1.0.1.r7-rel` (VIDEO.LA.5.1.R1)
- Data: `data-kernel.lnx.5.0.r3-rel`
- BT/FM: `bt-kernel-css.lnx.16.0.r1-rel`
- Touch: `touch-kernel.lnx.11.0.r16-rel`
- SecureMSM: `sec-kernel.lnx.14.0.r38-rel`
- DSP: `dsp-kernel.lnx.2.2.r4-rel`
- SPU: `spu-kernel.lnx.3.0.r3-rel`
- Synx: `synx-kernel.lnx.3.0.r5-rel`
- MMRM: `mmrm-kernel.lnx.5.2.r6-rel`
- UBWCP: `ubwcp-kernel.lnx.1.0.r12-rel`

## Branches
- `lineage-24.0-6.12-clo`: Pure Qualcomm CLO upstream baseline (no OEM modifications).
- `lineage-24.0-6.12`: Distribution branch for Samsung SM8350 LineageOS 24 bringup.

## Companion Repositories
- SoC devicetrees: `https://github.com/LucasBlackLu/android_kernel_samsung_sm8350-devietrees`
