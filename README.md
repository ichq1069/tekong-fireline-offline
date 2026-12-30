# 特控火调勘查通 · 编译产物发布

> © 2026 刘灿  
> 本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。  
> 版权声明：© 2026 特控-刘灿。保留所有权利。

当前版本：**v3.3.4**（Windows 10 / 11 64 位标准版；另提供简易版、Win7 兼容版与统信 UOS / 龙芯兼容版，均完全离线运行；安卓版保持 v1.4.1）

本仓库仅公开发布编译后的可运行成果、兼容版离线包、插件包、使用说明与版权文档。

## 下载内容

| 文件 | 说明 | 位置 |
| --- | --- | --- |
| tekong-fireline-offline-v3.3.4.exe | Windows 10/11 标准版单文件（约 234.1 MB）：全功能，含视频分析（3 款默认 ONNX 模型内置：r3e6 768 / yolo26n 640 / YOLO11s 640；新增视频声音分析：波形 / 响度 / 峰值事件 / 导出 WAV 与前后 2 秒试听）、火灾素材库、插件框架与「3D复原」、项目/软件锁定、时间线、笔录、统计、内置 3D 预览与后台托盘；可选 YOLOv8m 640/960/1280 模型不随精简 exe 内置 | GitHub Releases v3.3.4 附件；Gitee 发行版为 .001 – .003 三个分卷 + merge-gitee-parts.bat |
| tekong-fireline-offline-win64-with-3d-v3.3.4.zip | 含 openPlan3D 3D 户型运行时（约 316.4 MB），解压后保持 openplan3d_runtime 与 exe 同目录 | GitHub Releases v3.3.4 附件；Gitee 发行版为 .001 – .004 四个分卷 + merge-gitee-parts.bat |
| tekong-fireline-offline-win7-v3.3.4.exe | Win7 兼容版（约 15.6 MB）：Windows 7 SP1 / 10 / 11 64 位，需 .NET Framework 4.6.2+ 与 WebView2 Runtime 109；保留图绘、时间线、笔录、统计、素材库、锁定、局域网与内置 3D 预览；不含视频分析、3D复原、3D 户型与拖拽导入（v3.3.4 为版本号与文档同步，不含 PyAV / FFmpeg） | Release 附件；官网下载区也可直接下载 |
| tekong-fireline-offline-uos-v3.3.4.zip | UOS / 龙芯兼容版离线包（约 1.5 MB）：统信 UOS V20 / 银河麒麟 V10 SP1 2203 / 深度 / Debian 系 Linux 64 位（LoongArch64 / x86_64），需 Python 3.7+、GTK3、WebKit2GTK 4.0 或 4.1、PyGObject 与 Pillow；纯 Python 依赖内置；不含视频分析、3D复原、3D 户型与系统托盘；v3.3.4 为版本号与文档同步，已在银河麒麟 V10 SP1 2203（龙芯 3A5000）真机验证 | Release 附件；官网下载区也可直接下载 |
| recon3d-core-1.0.0.tkplugin | 「3D建模还原」核心插件包（约 9 KB）：设置 → 插件管理导入安装后启用「3D复原」页 | Release 附件；本仓库 windows/plugins/recon3d-core-1.0.0.tkplugin |
| tekong-fireline-offline-manual-v3.3.4.txt | 完整功能、快捷键与注意事项 | Release 附件；本仓库 windows/使用说明.txt |
| tekong-fireline-offline-copyright-v3.3.4.txt | 版权声明、第三方开源许可与模型许可披露 | Release 附件；本仓库 windows/版权与开源声明.txt |
| tekong-fireline-offline-src-v3.3.4.zip | 源码包（含 GitHub Actions 流水线、3 个默认模型与插件源码，约 79.9 MB） | Release 附件 |
| checksums.txt | 交付文件 SHA256 校验值 | 本仓库根目录 |

> **说明**：Windows 简易版 exe（只保留图绘 / 笔录 / 勘验 / 损失统计，约 26.9 MB）目前仅在官网下载区提供，未上传 GitHub / Gitee 发行版。
>
> **Gitee 发行版分卷说明**：Gitee 单个发行版附件上限为 100 MB，因此标准版 exe 拆分为 3 个分卷（约 78.0 MB / 个），含 3D 户型合并包拆分为 4 个分卷（约 79.1 MB / 个）。请将所需文件的分卷与 merge-gitee-parts.bat 下载到同一文件夹，双击 bat 合并为完整文件后再使用（合并后 SHA256 见 checksums.txt）。Win7 兼容版、UOS 兼容版、文档、插件与源码包均为单文件，无需分卷。Gitee 空间配额有限，仅保留最新 v3.3.4；旧版本附件归档在 GitHub Releases。

**发行版页面**
- GitHub Releases：https://github.com/ichq1069/tekong-fireline-offline/releases/tag/v3.3.4
- Gitee 发行版：https://gitee.com/tz520/tekong-fireline-offline/releases/tag/v3.3.4
- 官网：https://tf-set.space.mcode.cn

## 安装与使用

1. Windows 10 / 11 64 位下载标准版 exe 直接双击运行；需要「3D户型」时下载含 3D 户型合并包并解压，保持 openplan3d_runtime 与 exe 同目录。
2. Windows 7 使用 Win7 兼容版，需先安装 .NET Framework 4.6.2+（推荐 4.8）与 Microsoft Edge WebView2 Runtime 109。
3. UOS / 龙芯电脑解压 UOS 离线包（统信 UOS / 银河麒麟 V10 SP1 / 深度 / Debian 系），在终端执行 `bash diagnose_uos.sh` 检查环境，再执行 `bash start_uos.sh` 启动；系统需 GTK3、WebKit2GTK 4.0 或 4.1、PyGObject 与 Pillow。
4. 使用 3D 建模还原插件时，在「设置 → 插件管理」导入 recon3d-core-1.0.0.tkplugin 并安装；GPU 重建运行时包（.tkdep）另行分发。
5. 首次运行若提示“未知发布者”，选择“更多信息 → 仍要运行”；详细操作见 windows/使用说明.txt。

## v3.3.4 更新摘要

### v3.3.4（2026-12-30）
- 视频声音分析：新增 PyAV 音轨解码（16 kHz 单声道），绘制波形与响度 dBFS 曲线，自动标记突发峰值事件（相对前 0.5 秒平均响度突增 ≥ 10 dB 且峰值 ≥ 0.003，默认冷却 4 秒）；点击峰值事件或波形可把视频帧定位到该时刻并高亮前后 2 秒；支持「试听前后 2 秒」（音画同步播放并自动暂停）与「只听声音」（单独播放片段）；支持导出完整 WAV，结果保存为 `<名>_声音分析.json` 与 `<名>_音频.wav`；RTSP / 摄像头 / 网络流不支持声音分析。
- 画面亮度 / 灯光波动异常辅助：不依赖 AI 模型，检测亮度突变（默认阈值 45）、全黑遮挡（暗像素 ≥ 90%）、强光过曝（高亮像素 ≥ 85%）与灯光闪烁 / 波动（2.5 秒窗口内平均亮度摆动 ≥ 18 且 ≥ 3 次摆臂 / ≥ 2 次折返）；命中后以「画面亮度异常」写入告警记录、events.csv、report.json、记录图片及 Word / PDF 报告，报告参数表注明「画面亮度 / 灯光波动辅助」，阈值可在高级参数调整。
- 生成记录图片来源开关：右侧「生成记录图片」上方新增「按告警」（默认）/「按检出」/「告警+检出」三档；「按检出」显示按节流间隔保存的原始检出标注截图（卡片带「检出」徽标，仅浏览、不写入报告、不提供剔除），「告警+检出」按视频时间合并显示；「入报告」勾选仅作用于告警图片。
- 视频分析界面折叠优化：左侧监控时间校对、视频流 / 摄像头、关注要素、检测区域、重点区域、分析参数与模型区块改为可折叠，默认只展开项目视频、关注要素与分析参数。
- 同步发布 PC / Win7 / UOS / 简易版四端 v3.3.4（Win7 / UOS / 简易版为版本号与文档同步，均仍不含视频分析及其依赖）；安卓版保持 v1.4.1。
- 新增依赖与许可：PyAV 18.1.1（BSD-3-Clause，内置 FFmpeg）随标准版 exe 打包；版权与开源声明同步补充 PyAV 许可（licenses/PyAV-BSD-3-Clause.txt）。
- 测试说明：本版本视频 / 音频分析模拟测试所用素材仅用于本地临时测试，不随安装包 / 源码包分发，非商用，请于 24 小时内删除。

### v3.3.3（2026-12-29）
- 视频分析模型分离与按需加载、双时间口径（首次检出时间 / 告警确认时间）、重点区域分型（运动变化 / 小烟雾 / 人员进出）、一键场景预设、告警联动跳帧与大图缩放 / 回放前 3 秒、进度条同步与截图修复；新增 Windows 简易版；UOS 修复 GTK / WebKit 兼容问题并在银河麒麟 V10 SP1 2203（龙芯 3A5000）真机验证。

### v3.3.2（2026-12-28）
- 火灾时间线单输入框自动分隔显示、默认日期取火灾当天；询问 / 勘验笔录问答回车跳转与文稿模式；图绘旋转 / 复制按钮；报告图片「入报告」勾选；Win7 兼容版与 UOS 兼容版首次发布。

## 验证与构建说明

- 各交付文件校验值见 checksums.txt；v3.3.4 标准版 exe 已完成成品自检（版本 3.3.4、渲染、统计 / 时间线 / 笔录 / 视频分析报告 Word·PDF 导出、视频模型推理与 OCR、音频解析 depsOk/analyzeOk=true）；新增功能（声音分析 / 亮度异常 / 记录图片分类）自测全部通过。
- Win7 兼容版 exe / UOS 兼容版已完成版本号与文档同步并通过本地自动化测试；Win7 尚未在真机上完成最终验收；UOS 兼容版已在银河麒麟 V10 SP1 2203（龙芯 3A5000）真机验证，详见各分支使用说明。

## 开源致谢与版权

- 本项目版权：© 2026 特控-刘灿。保留所有权利。本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。
- openPlan3D（MIT License，Copyright (c) 2026 theLodgeStudio，https://github.com/laanlabs/openPlan3D）：门窗开洞、2D 画布交互与 263 种组件库参考；合并版包含其 3D 运行时。许可证全文见 licenses/openPlan3D-MIT.txt 与 windows/版权与开源声明.txt。
- 其他开源组件：PyWebView（BSD-3-Clause）、Pillow（MIT-CMU）、openpyxl（MIT）、cryptography（Apache-2.0 / BSD-3-Clause）、pystray（LGPL-3.0）、ONNX Runtime（MIT）、OpenCV（Apache-2.0）、NumPy（BSD-3-Clause）、PyAV（BSD-3-Clause，内置 FFmpeg）、RapidOCR / rapidocr_onnxruntime（Apache-2.0，依赖 pyclipper MIT、Shapely BSD-3-Clause、PyYAML MIT、six MIT、tqdm MIT / MPL-2.0）、Python（PSF License）、Microsoft Edge WebView2 Runtime；UOS 版另含 GTK3 / WebKit2GTK / PyGObject。
- 视频分析模型：fire_smoke_r3_e6_final_768_fp32.onnx 取自 Supakorn289/fire-smoke-detection-r3e6 v1.0.0-r3e6（该仓库未声明整体许可；权重由 Ultralytics YOLOv8 训练，遵循 AGPL-3.0）；fire_smoke_yolo26n_640.onnx 取自 Ilker-Findik/FireDetection v0.2.0（仓库 MIT；权重由 Ultralytics 训练，遵循 AGPL-3.0）；person_vehicle_yolo11s_640.onnx 为 Ultralytics YOLO11s COCO 导出（AGPL-3.0）。模型文件按原样随程序内置，仅用于火焰 / 烟雾与人员车辆辅助识别。
- 本软件为离线绘图、统计、时间线、笔录、视频与声音分析、3D 示意辅助工具，默认不联网、不上传任何数据；检测、声音分析与 3D 示意结果仅作辅助参考，不能替代现场判断；3D 模型不作为测量、损失核定或鉴定依据。询问 / 勘验笔录仅提供格式与本地导出，签名、捺印与日期由打印后手写。

---
