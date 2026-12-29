# TEF668X Radio Tuner Web Console

TEF668X Radio Tuner 的网页上位机，用于通过串口控制 TEF668X 接收机，并在浏览器中播放、录制和分析接收机音频。音频输入不限于 `TEF668X Audio` USB 声卡，也支持普通 TEF6686 收音机的 3.5mm 线路输出 / 耳机口接入电脑线路输入或麦克风。

Web Console for the TEF668X Radio Tuner: serial control in Chrome/Edge, with audio playback, recording, spectrum analysis and digital-mode decoding in the browser. Audio input can come from a `TEF668X Audio` USB sound card, any USB audio interface, or a regular TEF6686 radio's line-out/headphone jack connected to PC line-in or microphone.

## 界面预览 / Screenshot

![TEF668X Radio Tuner Web Console 主界面](docs/images/main-ui-v2.png)

## 功能 / Features

- Web Serial 串口控制：频率、模式（FM / AM / USB / LSB / NFM / SAM）、带宽、音量、AGC、去加重、校准 PPM、天线切换
- 扫频与频点图，支持点击曲线或峰值直接调谐
- 音频输入 / 输出设备选择、播放、录音、MP3 导出
- 音频频谱与瀑布图，支持 FT8/WSPR 时隙标记和解码结果叠加
- 解码模式：
  - CW
  - RTTY
  - PSK31
  - NAVTEX / SITOR-B（消息解析和警报提醒）
  - WSPR（多信号解码）
  - FT8
  - APRS 1200 baud AFSK（地图 / 站点列表 / 天气 / 消息 / 轨迹回放）
  - SSTV（VIS 自动识别 / 手动模式）
  - WEFAX（自动倾斜校正 / 定时接收）
- FT8 / WSPR 本机通联地图（高德 / 高德卫星 / OpenStreetMap）
- 离线呼号前缀解析（国家/地区、CQ、ITU 分区、大洲）
- 统一解码日志导出（TXT / CSV / JSON）
- SSTV / WEFAX 图像图库
- 中英文界面切换
- WebUSB DFU 固件刷写入口（仅桌面 Chrome/Edge）

## 环境要求 / Requirements

- Windows + Chrome 或 Edge（桌面版）
- 通过 `http://localhost` 访问，Web Serial、麦克风和 WebUSB 才能工作
- Python 3（仅用于启动本地静态 HTTP 服务）
- 任意可用音频输入：`TEF668X Audio` USB 声卡、普通 USB 声卡、3.5mm 线路输入或麦克风输入
- 串口控制需要兼容 TEF668X Radio Tuner 固件的接收机；普通 TEF6686 收音机没有兼容串口时，仍可使用音频播放、频谱、瀑布图、录音和解码功能

> 本仓库只包含网页上位机，不包含 STM32 固件源码。

## 启动 / Run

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

## 使用步骤 / Quick Start

1. 将接收机音频输出连接到电脑：可用 `TEF668X Audio` USB 声卡、普通 USB 声卡，或普通 TEF6686 收音机的 3.5mm 线路/耳机输出接到电脑 `Line In` / 麦克风输入
2. 用 Chrome / Edge 打开网页
3. 需要串口控制时点击“连接串口”，选择 TEF668X 串口；普通收音机可跳过这一步直接使用音频功能
4. 点击“音频设备”，选择接收机对应的音频输入设备和电脑音频输出设备，点击“开始播放”
5. 需要串口控制时，在左侧选择模式和频率；普通收音机直接在收音机上调谐
6. 在右下角“解码”面板选择需要的解码模式

解码建议：

- APRS：NFM 模式，带宽 `W8000`，去加重 `D2`（关闭），音量避免削波
- CW / RTTY / PSK31 / WEFAX：USB 或 LSB 模式
- SSTV：HF 短波用 USB / LSB；FM 对讲机或中继用 NFM
- NAVTEX：USB / LSB，100 baud FSK
- FT8 / WSPR：USB 模式，接收机音频电平保持适中

## 目录结构 / Files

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

## 第三方组件 / Third-party

- Leaflet：地图显示
- lame.min.js：MP3 编码
- ft8_lib / FT8 WASM：FT8 解码
- `callsign-data.js`：基于 AD1C country-files `cty.dat` 的 DXCC 前缀数据
- 地图瓦片：高德地图 / OpenStreetMap，遵循各自服务条款

第三方组件保留其各自原有许可；重新发布前请确认并保留相应许可与署名信息。

## 许可 / License

本项目采用 **GNU General Public License v3.0 (GPL-3.0)** 开源，详见 [LICENSE](LICENSE)。

第三方组件的版权与许可见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)，它们保留各自原有许可。
