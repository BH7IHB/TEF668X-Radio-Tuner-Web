# Third-party notices

本仓库包含或使用了以下第三方组件与数据。它们保留各自原有许可，GPL-3.0 许可不改变这些组件的原始许可条款。

## Leaflet

- 文件：`leaflet/leaflet.js`、`leaflet/leaflet.css`
- 版本：1.9.4
- 作者：Vladimir Agafonkin, CloudMade
- 许可：BSD-2-Clause
- 项目：https://leafletjs.com/

```text
Copyright (c) 2010-2023, Vladimir Agafonkin
Copyright (c) 2010-2011, CloudMade
All rights reserved.

Redistribution and use in source and binary forms, with or without modification,
are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice, this
   list of conditions and the following disclaimer.
2. Redistributions in binary form must reproduce the above copyright notice,
   this list of conditions and the following disclaimer in the documentation
   and/or other materials provided with the distribution.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS" AND
ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED.
```

## lamejs / LAME

- 文件：`lame.min.js`
- 说明：浏览器端 MP3 编码库，基于 lamejs / LAME 3.98.4
- 许可：LGPL（lamejs 为 LGPL-3.0；LAME 为 LGPL-2.0，详见上游）
- 项目：https://github.com/zhuker/lamejs

## ft8_lib (FT8 WASM)

- 文件：`ft8/index2.js`、`ft8/decode.wasm`、`ft8/encode.wasm`
- 说明：FT8 解码/编码 WASM 模块，基于 ft8_lib
- 许可：MIT（详见上游）
- 项目：https://github.com/kgoba/ft8_lib

## 呼号前缀数据

- 文件：`callsign-data.js`
- 数据来源：AD1C country-files.com `cty.dat`（DXCC 前缀与分区数据）
- 项目：https://www.country-files.com/cty/
- 说明：仅用于离线呼号国家/地区、CQ、ITU 分区解析，请遵循数据来源方的使用条款。

## 地图瓦片

页面可加载高德地图、高德卫星和 OpenStreetMap 瓦片。地图瓦片由对应服务提供，使用时应遵循其服务条款与署名要求；OpenStreetMap 数据遵循 ODbL。
