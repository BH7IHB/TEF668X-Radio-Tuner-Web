# TEF668X Radio Tuner Web Console

TEF668X Radio Tuner 网页上位机：通过浏览器串口控制 TEF668X 接收机，或**不接串口**，仅用电脑音频输入连接普通 TEF6686 收音机进行音频播放、频谱分析、瀑布图、录音和数字模式解码。

Web Console for the TEF668X Radio Tuner: control the receiver from Chrome/Edge via Web Serial, or use it in **audio-only mode** with a regular TEF6686 radio connected to the PC audio input for playback, spectrum/waterfall display, recording and digital-mode decoding — no serial connection required.

## 界面预览 / Screenshot

![TEF668X Radio Tuner Web Console 主界面](docs/images/main-ui-v3.png)

## 中文说明

### 主要功能

- **两种使用方式**
  - **纯音频模式（不接串口）**：手动在收音机上调谐，电脑只负责采集音频，可使用频谱、瀑布图、录音和各类音频解码
  - **完整串口控制模式**：通过 Web Serial 控制频率、模式（FM / AM / USB / LSB / NFM / SAM）、带宽、音量、AGC、去加重、校准 PPM、天线切换
- 扫频与频点图，支持点击曲线或峰值直接调谐（需要串口控制）
- 音频输入 / 输出设备选择、播放、录音、MP3 导出
- 音频频谱与瀑布图，支持 FT8/WSPR 时隙标记和解码结果叠加
- 解码模式：
  - CW（自动 WPM、AFC）
  - RTTY（自动音调、AFC）
  - PSK31（自动音调、AFC）
  - NAVTEX / SITOR-B（消息解析和警报提醒）
  - WSPR（多信号解码）
  - FT8
  - APRS 1200 baud AFSK（地图 / 站点列表 / 天气 / 消息 / 轨迹回放）
  - SSTV（VIS 自动识别 / 手动模式）
  - WEFAX（自动倾斜校正 / 定时接收）
  - 时码 TIME（BPC 68.5 kHz、CHU、WWV/WWVH：连续两帧确认、UTC/北京时间、与系统时钟偏差；只显示不改系统时钟；带离线合成信号自检）
- 呼号高亮、关键词提示、定时文本保存
- FT8 / WSPR 本机通联地图（高德 / 高德卫星 / OpenStreetMap）
- 离线呼号前缀解析（国家/地区、CQ、ITU 分区、大洲）
- 统一解码日志导出（TXT / CSV / JSON）
- SSTV / WEFAX 图像图库
- 中英文界面切换
- WebUSB DFU 固件刷写入口（需要桌面 Chrome/Edge，仅在连接兼容固件时使用）

### 音频输入方式

不要求必须使用 USB 声卡。支持：

- `TEF668X Audio` USB 声卡
- 普通 USB 声卡 / USB 音频采集卡
- 普通 TEF6686 收音机的 3.5mm 耳机口或线路输出 → 电脑 `Line In`（推荐）
- 3.5mm 输出 → 电脑麦克风输入（注意音量和偏置噪声）

> 建议优先使用 `Line In` 线路输入，并将收音机音量调到不过载的位置。

### 纯音频模式：不连接串口

适合普通 TEF6686 收音机，或者只使用音频功能的场景：

1. 将收音机音频输出连接到电脑音频输入
2. 用 Chrome / Edge 打开网页
3. **不要点击“连接串口”**（或忽略串口连接）
4. 点击顶部 **音频设备**，选择接收机对应的音频输入设备（如 `Line In` / `USB Audio` / 麦克风）和电脑音频输出设备
5. 点击 **开始播放**
6. 直接在收音机上手动调谐频率和切换模式
7. 在右下角 **解码** 面板选择需要的解码模式

纯音频模式可使用：

- 音频频谱、瀑布图
- 录音、MP3 导出
- CW、RTTY、PSK31、NAVTEX、SSTV、WEFAX
- APRS、FT8、WSPR（按对应模式输出音频时）
- 时码 TIME（BPC / CHU / WWV / WWVH；快捷调谐按钮在未连接串口时只填入频率，需在收音机上手动调谐；请用 AM 模式接收）
- 音频电平、SNR
- 呼号解析、解码日志导出、图库等

纯音频模式不能使用（这些依赖串口控制）：

- 网页调谐频率
- 网页切换模式、带宽
- 网页扫频
- 天线切换、PPM 校准
- 设备 RSSI / 状态回读
- DFU 刷写

> 音频解码器启动时会自动打开“音频设备”中选择的输入设备；点击“开始播放”主要用于监听、录音和确认音频电平。

### 完整串口控制模式

适合使用 TEF668X Radio Tuner 固件的接收机：

1. 接收机通过 USB 连接电脑
2. 用 Chrome / Edge 打开网页
3. 点击 **连接串口**，选择 TEF668X 串口
4. 点击 **音频设备**，选择接收机音频输入和电脑音频输出，点击 **开始播放**
5. 在左侧选择模式和频率
6. 在右下角“解码”面板选择需要的解码模式

### 环境要求

- Windows + 桌面版 Chrome 或 Edge
- 通过 `http://localhost` 访问（Web Serial、麦克风和 WebUSB 需要）
- Python 3（用于启动本地静态 HTTP 服务）
- 音频输入设备（`TEF668X Audio`、USB 声卡、线路输入或麦克风）
- 串口控制需要兼容 TEF668X Radio Tuner 固件的接收机；普通 TEF6686 收音机可只用纯音频模式

### 启动

方法一：双击 `start.bat`

方法二：

```bash
python serve.py
```

然后打开：

```text
http://localhost:8000/index.html
```

`serve.py` 会发送 no-cache 响应头，避免浏览器继续使用旧页面。

### 解码使用建议

- **CW / RTTY / PSK31 / WEFAX**：USB 或 LSB 模式
- **APRS**：NFM 模式，带宽尽量宽（如 `W8000`），关闭去加重，音量避免削波
- **SSTV**：HF 短波用 USB / LSB；FM 对讲机或中继用 NFM
- **NAVTEX**：USB / LSB，100 baud FSK
- **FT8 / WSPR**：USB 模式，音频电平保持适中，避免削波
- **时码 TIME**：AM 模式接收；BPC 68.5 kHz（1 kHz 步进调到 69 kHz 时偏 0.5 kHz 仍可解调；北京时间 05:00–09:00 停机）、CHU 3330 / 7850 / 14670 kHz（需同分钟第 31 秒 B 帧年份）、WWV/WWVH 2500 / 5000 / 10000 / 15000 / 20000 kHz（无校验位，需连续两个整分钟一致）。连续两帧（BPC/CHU）或两分钟（WWV/WWVH）一致后才显示结果；精度受传播与声卡延迟影响，典型约 0.05–0.5 秒，页面不会修改系统时钟。可点击“离线自检”用合成信号验证解码、确认门限、快捷调谐与中英文界面

### 目录结构

```text
web-host/
├── index.html          网页全部界面与逻辑
├── serve.py            本地无缓存 HTTP 服务
├── start.bat           Windows 启动脚本
├── callsign-data.js    离线呼号前缀数据
├── lame.min.js         MP3 编码库
├── leaflet/            地图显示库
├── ft8/                FT8 解码 WASM 模块
├── docs/images/        README 界面截图
├── DOC_频率支持与通信协议.md   串口通信协议与频率支持说明
├── LICENSE             GPL-3.0 许可证
└── THIRD_PARTY_NOTICES.md      第三方组件许可说明
```

### 第三方组件

- Leaflet：地图显示
- lame.min.js：MP3 编码
- ft8_lib / FT8 WASM：FT8 解码
- `callsign-data.js`：基于 AD1C country-files `cty.dat` 的 DXCC 前缀数据
- 地图瓦片：高德地图 / OpenStreetMap，遵循各自服务条款

第三方组件保留其各自原有许可，详见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。

### 许可

本项目采用 **GNU General Public License v3.0 (GPL-3.0)** 开源，详见 [LICENSE](LICENSE)。

---

## English Guide

### Overview

TEF668X Radio Tuner Web Console runs entirely in Chrome/Edge. It supports two workflows:

1. **Audio-only mode (no serial connection)**
   - Connect any radio's audio output (for example a regular TEF6686 handheld/desktop receiver, 3.5mm line-out or headphone jack) to the PC's line-in, microphone input, or USB sound card.
   - Tune manually on the radio itself.
   - Use the web console for audio playback, spectrum/waterfall, recording, and digital-mode decoding.

2. **Full control mode (Web Serial)**
   - Connect a receiver running compatible TEF668X Radio Tuner firmware over USB serial.
   - Control frequency, mode (FM / AM / USB / LSB / NFM / SAM), bandwidth, volume, AGC, de-emphasis, PPM calibration and antenna from the browser.

### Features

- Web Serial receiver control (optional)
- Sweep chart and click-to-tune (requires serial control)
- Audio input/output device selection, playback, recording and MP3 export
- Audio spectrum and waterfall, with FT8/WSPR slot markers and decode overlays
- Decoders:
  - CW (auto WPM, AFC)
  - RTTY (auto tone, AFC)
  - PSK31 (auto tone, AFC)
  - NAVTEX / SITOR-B (message parsing and alerts)
  - WSPR (multi-signal decoding)
  - FT8
  - APRS 1200 baud AFSK (map, station list, weather, messages, track playback)
  - SSTV (auto VIS / manual mode)
  - WEFAX (auto slant correction / scheduled reception)
  - Time Code TIME (BPC 68.5 kHz, CHU, WWV/WWVH: two-consecutive-frame confirmation, UTC/Beijing time, offset from system clock; display only, system clock untouched; built-in offline synthesized-signal self-test)
- Callsign highlighting, keyword alerts, timed text saving
- Local FT8 / WSPR contact map (Amap / Amap Satellite / OpenStreetMap)
- Offline callsign/DXCC lookup (country, CQ zone, ITU zone, continent)
- Unified decode log export (TXT / CSV / JSON)
- SSTV / WEFAX image gallery
- Chinese / English UI switch
- WebUSB DFU firmware flashing entry (desktop Chrome/Edge only)

### Audio input options

A `TEF668X Audio` USB sound card is **not required**. Any of the following works:

- `TEF668X Audio` USB sound card
- Any generic USB sound card / USB audio capture device
- Regular TEF6686 radio headphone or line-out → PC **Line In** (recommended)
- 3.5mm output → PC **microphone input** (watch volume and bias noise)

> Prefer a line-level input and keep the radio volume low enough to avoid clipping.

### Audio-only mode (no serial connection)

1. Connect the radio audio output to the PC audio input.
2. Open the page in desktop Chrome/Edge via `http://localhost`.
3. Do **not** click “Connect Serial”.
4. Click **Audio Device** at the top, select the radio audio input (Line In / USB Audio / microphone) and your PC output device.
5. Click **Start Playback**.
6. Tune the radio manually and switch modes on the radio.
7. Open the **Decode** panel and start the desired decoder.

Available in audio-only mode:

- Audio spectrum and waterfall
- Recording and MP3 export
- CW, RTTY, PSK31, NAVTEX, SSTV, WEFAX
- APRS, FT8, WSPR (when the radio provides suitable audio for the mode)
- Time Code TIME (BPC / CHU / WWV / WWVH; quick-tune buttons only fill the frequency when serial is not connected, so tune the radio manually; receive in AM mode)
- Audio level / SNR
- Callsign lookup, decode log export, image gallery

Unavailable without serial control:

- Browser-side tuning, mode/bandwidth switching, sweep
- Antenna switch and PPM calibration
- Device RSSI/status readback
- DFU flashing

> Decoders open the audio input selected in **Audio Device** directly. **Start Playback** is mainly for monitoring, recording and checking audio level.

### Full serial control mode

1. Connect a compatible TEF668X receiver over USB.
2. Open the page in desktop Chrome/Edge.
3. Click **Connect Serial** and choose the receiver serial port.
4. Click **Audio Device**, select the receiver audio input and PC output, then click **Start Playback**.
5. Select mode and frequency on the left.
6. Choose a decoder in the bottom-right **Decode** panel.

### Requirements

- Windows + desktop Chrome or Edge
- Opened via `http://localhost` (required by Web Serial, microphone and WebUSB)
- Python 3 (for the local no-cache static server)
- An audio input device (`TEF668X Audio`, USB sound card, line-in or microphone)
- Serial control requires compatible TEF668X Radio Tuner firmware; regular TEF6686 radios can still use audio-only mode

### Run

Option 1: double-click `start.bat`

Option 2:

```bash
python serve.py
```

Then open:

```text
http://localhost:8000/index.html
```

`serve.py` sends no-cache headers so the browser always loads the latest page.

### Decoder tips

- **CW / RTTY / PSK31 / WEFAX**: USB or LSB mode
- **APRS**: NFM mode, wide bandwidth (e.g. `W8000`), de-emphasis off, avoid audio clipping
- **SSTV**: USB/LSB on HF; NFM for FM handhelds or repeaters
- **NAVTEX**: USB/LSB, 100 baud FSK
- **FT8 / WSPR**: USB mode, moderate audio level, avoid clipping
- **Time Code TIME**: AM mode. BPC 68.5 kHz (69 kHz on a 1 kHz grid is 0.5 kHz off and still decodes; off air 05:00–09:00 Beijing time), CHU 3330 / 7850 / 14670 kHz (needs the Format B year at second 31 of the same minute), WWV/WWVH 2500 / 5000 / 10000 / 15000 / 20000 kHz (no parity; two consecutive full minutes must agree). Results appear only after two consecutive frames (BPC/CHU) or minutes (WWV/WWVH) agree. Accuracy depends on propagation and sound-card latency, typically about 0.05–0.5 s; the system clock is never modified. Use “Offline Self-Test” to verify decoding, confirmation gating, quick tuning and Chinese/English UI with synthesized signals.

### Third-party components

- Leaflet: interactive maps
- lame.min.js: MP3 encoding
- ft8_lib / FT8 WASM: FT8 decoding
- `callsign-data.js`: DXCC prefix data based on AD1C country-files `cty.dat`
- Map tiles: Amap / OpenStreetMap, subject to their respective terms of service

Third-party components retain their original licenses. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

### License

This project is licensed under the **GNU General Public License v3.0 (GPL-3.0)**. See [LICENSE](LICENSE).
