# HELIX Optimizer

Performance optimization addon for [HELIX](https://store.steampowered.com/app/HELIX) — fixes lag, low FPS, freezing, and long loading times on low-end hardware.

> **Officially allowed** — confirmed by HELIX development team that user `.ini` config overrides are permitted.

![Before/After](https://img.shields.io/badge/FPS-10--15%20→%2025--35-brightgreen?style=for-the-badge)
![Safe](https://img.shields.io/badge/Ban%20Risk-None-blue?style=for-the-badge)
![Size](https://img.shields.io/badge/Size-~20KB-lightgrey?style=for-the-badge)

---

## The Problem

HELIX ships with Unreal Engine 5.7's most demanding rendering features enabled by default:

- Lumen Global Illumination + Hardware Ray Tracing
- Virtual Shadow Maps
- MegaLights
- Temporal Super Resolution (TSR)
- Volumetric Fog, Hair Strands, Mesh Distance Fields
- 5000 MB texture streaming pool
- No PSO shader disk cache

These are designed for RTX 3070+ desktops. On integrated GPUs, older laptops, and budget PCs, the game runs at 10-15 FPS with constant freezing.

---

## Results

Tested on AMD Ryzen 5 5600H + Radeon Vega 7 iGPU (2GB UMA), 16GB RAM:

| Scenario | Before | After |
|----------|--------|-------|
| Indoor gameplay | 10-15 FPS | **25-30 FPS** |
| Outdoor gameplay | 10-15 FPS | **30-40 FPS** |
| Map load (Pacifica) | 28 sec freeze | **8-12 sec, no freeze** |
| Server join time | 60+ sec | **15-25 sec** |
| Shader stutter | Every session | **First session only** |

---

## Install

### Method 1: One-Click Installer (easiest)

1. Download the [latest release](../../releases/latest)
2. Extract anywhere (Desktop is fine)
3. Close HELIX if running
4. Double-click **`INSTALL.bat`**
5. Launch HELIX from Steam normally

### Method 2: Manual Install (without bat file)

If you don't want to run bat files, you can copy the config files manually:

**Step 1:** Find your HELIX game folder. Common locations:
```
C:\Program Files (x86)\Steam\steamapps\common\HELIX\
D:\SteamLibrary\steamapps\common\HELIX\
E:\SteamLibrary\steamapps\common\HELIX\
```
> **Tip:** In Steam → Right-click HELIX → Manage → Browse Local Files

**Step 2:** Navigate to the config folder inside your HELIX install:
```
SandboxGame\Saved\Config\Windows\
```
Full path example:
```
D:\SteamLibrary\steamapps\common\HELIX\SandboxGame\Saved\Config\Windows\
```
> If the `Windows` folder doesn't exist, create it manually.

**Step 3:** If you already have files there (`Engine.ini`, `Game.ini`, `GameUserSettings.ini`), rename them to keep as backup:
```
Engine.ini           → Engine.ini.backup
Game.ini             → Game.ini.backup
GameUserSettings.ini → GameUserSettings.ini.backup
```

**Step 4:** Copy these 3 files from the `Config/` folder of this repo into that `Windows` folder:
```
Config\Engine.ini           → paste into Windows\
Config\Game.ini             → paste into Windows\
Config\GameUserSettings.ini → paste into Windows\
```

**Step 5:** Launch HELIX from Steam. Done!

### Method 3: Git Clone

```bash
git clone https://github.com/YOUR-USERNAME/HELIX-Optimizer.git
cd HELIX-Optimizer
# Then follow Method 1 (INSTALL.bat) or Method 2 (manual copy)
```

The installer **auto-detects** your HELIX location on any drive. If it can't find it, it asks you to paste the path.

---

## Uninstall

### Option A: One-Click
Run `HELIX-Optimizer-UNINSTALL.bat` in your HELIX game folder

### Option B: Manual
Delete these 3 files:
```
SandboxGame\Saved\Config\Windows\Engine.ini
SandboxGame\Saved\Config\Windows\Game.ini
SandboxGame\Saved\Config\Windows\GameUserSettings.ini
```
Then rename your backups back (remove `.backup` from the name):
```
Engine.ini.backup           → Engine.ini
Game.ini.backup             → Game.ini
GameUserSettings.ini.backup → GameUserSettings.ini
```
If you don't have backups, just delete the files — the game will recreate defaults on next launch.

### Option C: Steam Verify
Steam → HELIX → Properties → Installed Files → Verify Integrity of Game Files

---

## What It Changes

### Engine.ini (rendering + streaming)

| Feature | Stock | Optimized | Why |
|---------|-------|-----------|-----|
| Lumen GI | ON | OFF | #1 GPU killer, needs RTX hardware |
| Ray Tracing | ON | OFF | AMD iGPU has no RT cores |
| Virtual Shadow Maps | ON | OFF | Needs 4+ GB VRAM |
| MegaLights | ON | OFF | UE5.7 heavy feature |
| TSR upscaling | ON | TAA | TSR costs 3x more than TAA |
| Nanite detail | MaxPixelsPerEdge=2 | =8 | 4x less geometry work |
| SSR reflections | Quality 1 | OFF | Heavy on indoor scenes |
| Volumetric Fog | ON | OFF | Atmosphere effect, expensive |
| Hair Strands | ON | OFF | MetaHuman hair, very heavy |
| Distance Fields | Generated at load | OFF | Huge CPU spike, only for Lumen |
| Texture pool | 5000 MB | 1500 MB | UMA systems can't handle 5GB |
| PSO disk cache | OFF | ON | Fixes shader stutter after 1st session |
| Render resolution | 80% | 60% + dynamic | Auto-adjusts to maintain FPS |
| World Partition | Loads everything | 128m radius, async | Fixes map load freeze |
| Niagara FX | Full quality | Minimal | Saves GPU + CPU |
| Physics | Full iterations | Reduced | Saves CPU |
| Animation | Full tick | Budget system | Distant NPCs time-sliced |

### Game.ini (background services)

| Service | Stock | Optimized | Savings |
|---------|-------|-----------|---------|
| Sentry crash reporter | ON (background process) | OFF | ~100MB RAM + CPU |
| MetaHuman LipSync | ON (ONNX neural net) | OFF | CPU spikes removed |
| StudioTelemetry | ON | OFF | Network + CPU |

### GameUserSettings.ini (quality preset)

| Setting | Stock | Optimized |
|---------|-------|-----------|
| All scalability groups | 3 (High) | 0 (Lowest) |
| Resolution | 1920x1080 | 1280x720 |
| Dynamic Resolution | OFF | ON |
| FPS cap | 30 | 60 |
| VSync | OFF | OFF |

---

## Important Notes

- **No game files are modified** — only user config files in `Saved/` folder
- **No ban risk** — standard UE5 user settings, confirmed allowed by HELIX team
- **Steam Verify won't break anything** — it doesn't touch `Saved/` folder
- **First launch will be slow** — PSO shader cache needs to build (one time only)
- **Second launch onwards = smooth** — cached shaders load from disk
- **Backups are automatic** — originals saved as `*.backup` files

---

## First Launch Guide

After installing:

1. Launch HELIX from Steam
2. **First 5 minutes will have some stutter** — this is normal (shader cache building)
3. Play for 5-10 minutes, drive around the map
4. Quit the game
5. Launch again — **stutter is gone**, cache is warm

---

## Check FPS In-Game

Press **`~`** (tilde key, above Tab) to open console, then type:

```
stat fps
```

Other useful commands:
```
stat unit       (frame time breakdown)
stat memory     (RAM usage)
stat streaming  (texture streaming status)
```

---

## Troubleshooting

| Issue | Fix |
|-------|-----|
| Game looks too dark | In `Engine.ini` change `r.DynamicGlobalIlluminationMethod=0` to `=2` |
| Shadows pop in/out | In `Engine.ini` change `r.Shadow.Virtual.Enable=0` to `=1` |
| Too blurry | In `Engine.ini` change `r.ScreenPercentage=60` to `=80` |
| Network errors | Make sure Steam is running, launch from Steam (not bat file) |
| Game crashes | Run UNINSTALL.bat, then Steam Verify Files |
| No improvement | Your hardware may need 8+ GB RAM minimum |

---

## Compatibility

```
Game Build: 20260506.18139.384
Engine: Unreal Engine 5.7.4
Branch: ++vince+main-CL-0
Tested: May 2026
```

**Works on:**
- AMD integrated GPUs (Vega, RDNA iGPU)
- Intel integrated GPUs (UHD, Iris)
- NVIDIA GTX 1050/1060
- Any system with 8+ GB RAM

**Not needed for:**
- RTX 3060+ / RX 6700+ (stock settings already fine)

---

## For HELIX Developers

If you're from the HELIX team, here are the key performance issues found during testing:

1. **PSO disk cache disabled by default** (`r.D3D12.PSO.DiskCache=0`) — causes shader stutter every launch
2. **No hardware auto-detection** — all players get High/Epic regardless of GPU
3. **World Partition FlushAsyncLoading** — synchronous calls cause 28s map load freeze
4. **UnLua PushObjectCore spam** — 2691 bridge calls per session, 1987 in 3 seconds during player join
5. **Texture pool 5000MB** — too large for UMA systems with shared memory
6. **Lumen + RT enabled on non-RT hardware** — should auto-disable when no RT cores detected

Full technical analysis available in [TECHNICAL.md](TECHNICAL.md) (if interested).

---

## Contributing

Found better settings? Open a PR with:
- Your hardware specs
- What you changed
- FPS before/after

---

## License

MIT — use freely, modify, distribute.

---

## Author

**Ay-Eye** ([invalid0190](https://github.com/invalid0190))

HELIX Alpha Tester | Performance Optimization
