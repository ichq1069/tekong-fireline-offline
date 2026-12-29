# 特控火调勘查通 · 编译产物发布

> © 2026 刘灿  
> 本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。  
> 版权声明：© 2026 特控-刘灿。保留所有权利。

当前版本：**v3.3.3**（Windows 10 / 11 64 位标准版；另提供 Win7 兼容版与统信 UOS / 龙芯兼容版，均完全离线运行；安卓版保持 v1.4.1）

本仓库仅公开发布编译后的可运行成果、兼容版离线包、插件包、使用说明与版权文档。

## 下载内容

| 文件 | 说明 | 位置 |
| --- | --- | --- |
| tekong-fireline-offline-v3.3.3.exe | Windows 10/11 标准版单文件（约 205.4 MB）：全功能，含视频分析（3 款默认 ONNX 模型内置：r3e6 768 / yolo26n 640 / YOLO11s 640）、火灾素材库、插件框架与「3D复原」、项目/软件锁定、时间线、笔录、统计、内置 3D 预览与后台托盘；可选 YOLOv8m 640/960/1280 模型不随精简 exe 内置 | GitHub Releases v3.3.3 附件；Gitee 发行版为 .001 – .003 三个分卷 + merge-gitee-parts.bat |
| tekong-fireline-offline-win64-with-3d-v3.3.3.zip | 含 openPlan3D 3D 户型运行时（约 287.8 MB），解压后保持 openplan3d_runtime 与 exe 同目录 | GitHub Releases v3.3.3 附件；Gitee 发行版为 .001 – .004 四个分卷 + merge-gitee-parts.bat |
| tekong-fireline-offline-win7-v3.3.3.exe | Win7 兼容版（约 15.6 MB）：Windows 7 SP1 / 10 / 11 64 位，需 .NET Framework 4.6.2+ 与 WebView2 Runtime 109；保留图绘、时间线、笔录、统计、素材库、锁定、局域网与内置 3D 预览；不含视频分析、3D复原、3D 户型与拖拽导入（v3.3.3 为版本号与文档同步） | Release 附件；官网下载区也可直接下载 |
| tekong-fireline-offline-uos-v3.3.3.zip | UOS / 龙芯兼容版离线包（约 1.5 MB）：统信 UOS V20 / 银河麒麟 V10 SP1 2203 / 深度 / Debian 系 Linux 64 位（LoongArch64 / x86_64），需 Python 3.7+、GTK3、WebKit2GTK 4.0 或 4.1、PyGObject 与 Pillow；纯 Python 依赖内置；不含视频分析、3D复原、3D 户型与系统托盘；v3.3.3 修复 GTK / WebKit 兼容问题，已在银河麒麟 V10 SP1 2203（龙芯 3A5000）真机验证 | Release 附件；官网下载区也可直接下载 |
| recon3d-core-1.0.0.tkplugin | 「3D建模还原」核心插件包（约 9 KB）：设置 → 插件管理导入安装后启用「3D复原」页 | Release 附件；本仓库 windows/plugins/recon3d-core-1.0.0.tkplugin |
| tekong-fireline-offline-manual-v3.3.3.txt | 完整功能、快捷键与注意事项 | Release 附件；本仓库 windows/使用说明.txt |
| tekong-fireline-offline-copyright-v3.3.3.txt | 版权声明、第三方开源许可与模型许可披露 | Release 附件；本仓库 windows/版权与开源声明.txt |
| tekong-fireline-offline-src-v3.3.3.zip | 源码包（含 GitHub Actions 流水线、3 个默认模型与插件源码，约 79.9 MB） | Release 附件 |
| checksums.txt | 交付文件 SHA256 校验值 | 本仓库根目录 |

> **Gitee 发行版分卷说明**：Gitee 单个发行版附件上限为 100 MB，因此标准版 exe 拆分为 3 个分卷（约 68.5 MB / 个），含 3D 户型合并包拆分为 4 个分卷（约 71.9 MB / 个）。请将所需文件的分卷与 merge-gitee-parts.bat 下载到同一文件夹，双击 bat 合并为完整文件后再使用（合并后 SHA256 见 checksums.txt）。Win7 兼容版、UOS 兼容版、文档、插件与源码包均为单文件，无需分卷。Gitee 空间配额有限，仅保留最新 v3.3.3；旧版本附件归档在 GitHub Releases。

**发行版页面**
- GitHub Releases：https://github.com/ichq1069/tekong-fireline-offline/releases/tag/v3.3.3
- Gitee 发行版：https://gitee.com/tz520/tekong-fireline-offline/releases/tag/v3.3.3
- 官网：https://tf-set.space.mcode.cn

## 安装与使用

1. Windows 10 / 11 64 位下载标准版 exe 直接双击运行；需要「3D户型」时下载含 3D 户型合并包并解压，保持 openplan3d_runtime 与 exe 同目录。
2. Windows 7 使用 Win7 兼容版，需先安装 .NET Framework 4.6.2+（推荐 4.8）与 Microsoft Edge WebView2 Runtime 109。
3. UOS / 龙芯电脑解压 UOS 离线包（统信 UOS / 银河麒麟 V10 SP1 / 深度 / Debian 系），在终端执行 `bash diagnose_uos.sh` 检查环境，再执行 `bash start_uos.sh` 启动；系统需 GTK3、WebKit2GTK 4.0 或 4.1、PyGObject 与 Pillow。
4. 使用 3D 建模还原插件时，在「设置 → 插件管理」导入 recon3d-core-1.0.0.tkplugin 并安装；GPU 重建运行时包（.tkdep）另行分发。
5. 首次运行若提示“未知发布者”，选择“更多信息 → 仍要运行”；详细操作见 windows/使用说明.txt。

## v3.3.3 更新摘要

### v3.3.3（2026-12-29）
- 视频分析模型分离与按需加载：火焰 / 烟雾与人员 / 车辆模型分别选择（火焰 / 烟雾默认 r3e6 768，回退 yolo26n 640；人员 / 车辆默认 YOLO11s 640），只勾选一类时不加载另一类模型；可选 YOLOv8m 640 / 960 / 1280 三档双类模型（不随精简 exe 内置）。
- 双时间口径：告警记录、events.csv、report.json 与 Word / PDF 报告同时输出「首次检出时间」（首次识别到疑似火焰 / 烟雾，作为事件取证起点）与「告警确认时间」（时序验证后推送报警），均含北京时间 / 监控时间 / 秒数与帧号；报告附时间口径说明。
- 重点区域分型：运动变化（帧差，不调用模型）、小烟雾（区域裁剪放大后调用火烟模型，置信度用「小烟雾区置信度」，默认 0.15）、人员进出（按人员框中心判定，同一段视频内同轨迹只报一次进入 / 离开并支持断轨续接去重，不做跨视频身份识别）；人员 / 车辆轨迹断轨续接去重（objTrackMissSec=1.5 秒默认）。
- 场景预设与参数：「一键场景（推荐）」提供室内屏幕翻拍、室外灯光/阳光、画质极差/抖动三档，自动填好时序确认、采样帧率与确认窗口；高级参数默认折叠。
- 交互修复：点击告警记录、缩略图或记录图片自动把视频帧定位到对应告警位置并打开大图；大图支持 0.25×–8× 放大 / 缩小、适应、滚轮、双击与拖动平移；支持从告警帧前 3 秒回放到该帧并暂停；修复截图按钮在部分画面无响应（Canvas 异常捕获与后端抽帧兜底）；拖动进度条时优先本地预览视频精确跳转并重绘，修复画面与进度延迟 / 不一致；修复画面缩放 / 平移越界，画布最小缩放限制为适应窗口。
- Win7 / UOS 兼容版同步为 v3.3.3（Win7 为版本号与文档同步；UOS 修复 GTK / WebKit 兼容问题；二者均仍不含视频分析、3D复原、3D 户型）；安卓版保持 v1.4.1。
- UOS / 龙芯兼容版兼容修复：移除 GTK set_opacity 调用；改用本地文件路径加载页面；以闭包替代 CSP 受限的 new Function；start_uos.sh / diagnose_uos.sh / install_uos.sh 去除 heredoc 并加固依赖检测与 pywebview 自检；已在银河麒麟 V10 SP1 2203（龙芯 3A5000）真机验证。
- 测试说明：本版本视频分析模拟测试所用第三方平台视频仅用于本地临时测试，不随安装包 / 源码包分发，非商用，请于 24 小时内删除。

### v3.3.2（2026-12-28）
- 火灾时间线单输入框自动分隔显示、默认日期取火灾当天；询问 / 勘验笔录问答回车跳转与文稿模式；图绘旋转 / 复制按钮；报告图片「入报告」勾选；Win7 兼容版与 UOS 兼容版首次发布。

## 验证与构建说明

- 各交付文件校验值见 checksums.txt；v3.3.3 标准版 exe 已完成成品自检（版本、渲染、统计 / 时间线 / 笔录 / 视频分析报告 Word·PDF 导出、视频模型推理与 OCR）；新增交互修复的自测 12/12 通过。
- Win7 兼容版 exe / UOS 兼容版已通过本地自动化测试；Win7 尚未在真机上完成最终验收；UOS 兼容版已在银河麒麟 V10 SP1 2203（龙芯 3A5000）真机验证，详见各分支使用说明。

## 开源致谢与版权

- 本项目版权：© 2026 特控-刘灿。保留所有权利。本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。
- openPlan3D（MIT License，Copyright (c) 2026 theLodgeStudio，https://github.com/laanlabs/openPlan3D）：门窗开洞、2D 画布交互与 263 种组件库参考；合并版包含其 3D 运行时。许可证全文见 licenses/openPlan3D-MIT.txt 与 windows/版权与开源声明.txt。
- 其他开源组件：PyWebView（BSD-3-Clause）、Pillow（MIT-CMU）、openpyxl（MIT）、cryptography（Apache-2.0 / BSD-3-Clause）、pystray（LGPL-3.0）、ONNX Runtime（MIT）、OpenCV（Apache-2.0）、NumPy（BSD-3-Clause）、RapidOCR / rapidocr_onnxruntime（Apache-2.0，依赖 pyclipper MIT、Shapely BSD-3-Clause、PyYAML MIT、six MIT、tqdm MIT / MPL-2.0）、Python（PSF License）、Microsoft Edge WebView2 Runtime；UOS 版另含 GTK3 / WebKit2GTK / PyGObject。
- 视频分析模型：fire_smoke_r3_e6_final_768_fp32.onnx 取自 Supakorn289/fire-smoke-detection-r3e6 v1.0.0-r3e6（该仓库未声明整体许可；权重由 Ultralytics YOLOv8 训练，遵循 AGPL-3.0）；fire_smoke_yolo26n_640.onnx 取自 Ilker-Findik/FireDetection v0.2.0（仓库 MIT；权重由 Ultralytics 训练，遵循 AGPL-3.0）；person_vehicle_yolo11s_640.onnx 为 Ultralytics YOLO11s COCO 导出（AGPL-3.0）。模型文件按原样随程序内置，仅用于火焰 / 烟雾与人员车辆辅助识别。
- 本软件为离线绘图、统计、时间线、笔录、视频分析与 3D 示意辅助工具，默认不联网、不上传任何数据；检测与 3D 示意结果仅作辅助参考，不能替代现场判断；3D 模型不作为测量、损失核定或鉴定依据。询问 / 勘验笔录仅提供格式与本地导出，签名、捺印与日期由打印后手写。

---
