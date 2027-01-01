# 特控火调勘查通 · 编译产物发布

> © 2026 刘灿  
> 本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。  
> 版权声明：© 2026 特控-刘灿。保留所有权利。

当前版本：**v3.3.8**（Windows 10 / 11 64 位标准版；另提供简易版、Win7 兼容版与统信 UOS / 龙芯兼容版，均完全离线运行；安卓版 v1.8.0）

本仓库仅公开发布编译后的可运行成果、兼容版离线包、插件包、使用说明与版权文档。

## 下载内容

| 文件 | 说明 | 位置 |
| --- | --- | --- |
| tekong-fireline-offline-v3.3.8.exe | Windows 10/11 标准版单文件（约 244.1 MB）：全功能，含视频分析（3 款默认 ONNX 模型内置；视频声音分析：波形 / 响度 / 峰值事件 / 导出 WAV 与前后 2 秒试听；画面亮度 / 灯光波动异常辅助；生成记录图片按告警 / 按检出 / 告警+检出）、手机视频同步到项目视频（配套安卓 v1.5.0）、火灾素材库、插件框架与「3D复原」（支持 .tkcap / 视频文件 / 图片文件夹输入）、内嵌 ytlabel 的「样本标注」（图片/视频标注、AI 自动标注、YOLO 数据集导出）、项目/软件锁定、时间线、笔录、统计、内置 3D 预览与后台托盘 | GitHub Releases v3.3.8 附件；Gitee 发行版为 .001 – .003 三个分卷 + merge-gitee-parts.bat |
| tekong-fireline-offline-win64-with-3d-v3.3.8.zip | 含 openPlan3D 3D 户型运行时（约 326.2 MB），解压后保持 openplan3d_runtime 与 exe 同目录 | GitHub Releases v3.3.8 附件；Gitee 发行版为 .001 – .004 四个分卷 + merge-gitee-parts.bat |
| tekong-fireline-offline-win7-v3.3.8.exe | Win7 兼容版（约 15.6 MB）：Windows 7 SP1 / 10 / 11 64 位，需 .NET Framework 4.6.2+ 与 WebView2 Runtime 109；保留图绘、时间线、笔录、统计、素材库、锁定、局域网与内置 3D 预览；不含视频分析、3D复原、3D 户型与拖拽导入（v3.3.8 为版本号与文档同步，不含 PyAV / FFmpeg） | Release 附件；官网下载区也可直接下载 |
| tekong-fireline-offline-uos-v3.3.8.zip | UOS / 龙芯兼容版离线包（约 1.5 MB）：统信 UOS V20 / 银河麒麟 V10 SP1 2203 / 深度 / Debian 系 Linux 64 位（LoongArch64 / x86_64），需 Python 3.7+、GTK3、WebKit2GTK 4.0 或 4.1、PyGObject 与 Pillow；纯 Python 依赖内置；不含视频分析、3D复原、3D 户型与系统托盘；v3.3.8 为版本号与文档同步，已在银河麒麟 V10 SP1 2203（龙芯 3A5000）真机验证 | Release 附件；官网下载区也可直接下载 |
| recon3d-core-1.0.3.tkplugin | 「3D建模还原」核心插件包（约 9 KB）：设置 → 插件管理导入安装后启用「3D复原」页 | Release 附件；本仓库 windows/plugins/recon3d-core-1.0.3.tkplugin |
| recon3d-lightmesh-1.2.0.tkdep | 「3D建模还原」重建运行时包 v1.1.0（约 285.7 MB）：内附 Brush 3DGS 渲染器（照片级 3DGS，需 NVIDIA 显卡，GTX 1060 6GB 可跑）与轻量网格引擎（CPU）；在 设置 → 插件管理 导入安装 | Release 附件；Gitee 发行版为 3 个分卷（.001–.003，与 merge-gitee-parts.bat 合并） |
| tekong-fireline-offline-manual-v3.3.8.txt | 完整功能、快捷键与注意事项 | Release 附件；本仓库 windows/使用说明.txt |
| tekong-fireline-offline-copyright-v3.3.8.txt | 版权声明、第三方开源许可与模型许可披露 | Release 附件；本仓库 windows/版权与开源声明.txt |
| tekong-fireline-offline-src-v3.3.8.zip | 源码包（含 GitHub Actions 流水线、3 个默认模型与插件源码，约 80.3 MB） | Release 附件 |
| checksums.txt | 交付文件 SHA256 校验值 | 本仓库根目录 |

> **说明**：Windows 简易版 exe（只保留图绘 / 笔录 / 勘验 / 损失统计，约 26.9 MB）目前仅在官网下载区提供，未上传 GitHub / Gitee 发行版。
>
> **安卓版**：v1.5.0（现场视频：拍摄 / 相册短视频，单条 ≤ 20MB，随 .fsp 回传电脑端自动进素材库并同步到「项目视频」）已上线官网下载区；本仓库不含 APK。
>
> **Gitee 发行版分卷说明**：Gitee 单个发行版附件上限为 100 MB，因此标准版 exe 拆分为 3 个分卷（约 81.4 MB / 个），含 3D 户型合并包拆分为 4 个分卷（约 81.6 MB / 个），重建运行时 1.2.0（.tkdep，约 285.7 MB）拆分为 3 个分卷（.001–.003）。请将所需文件的分卷与 merge-gitee-parts.bat 下载到同一文件夹，双击 bat 合并为完整文件后再使用（合并后 SHA256 见 checksums.txt）。Win7 兼容版、UOS 兼容版、文档、插件与源码包均为单文件，无需分卷。Gitee 空间配额有限，仅保留最新 v3.3.8；旧版本附件归档在 GitHub Releases。

**发行版页面**
- GitHub Releases：https://github.com/ichq1069/tekong-fireline-offline/releases/tag/v3.3.8
- Gitee 发行版：https://gitee.com/tz520/tekong-fireline-offline/releases/tag/v3.3.8
- 官网：https://tf-set.space.mcode.cn

## 安装与使用

1. Windows 10 / 11 64 位下载标准版 exe 直接双击运行；需要「3D户型」时下载含 3D 户型合并包并解压，保持 openplan3d_runtime 与 exe 同目录。
2. Windows 7 使用 Win7 兼容版，需先安装 .NET Framework 4.6.2+（推荐 4.8）与 Microsoft Edge WebView2 Runtime 109。
3. UOS / 龙芯电脑解压 UOS 离线包（统信 UOS / 银河麒麟 V10 SP1 / 深度 / Debian 系），在终端执行 `bash diagnose_uos.sh` 检查环境，再执行 `bash start_uos.sh` 启动；系统需 GTK3、WebKit2GTK 4.0 或 4.1、PyGObject 与 Pillow。
4. 使用 3D 建模还原插件时，在「设置 → 插件管理」先导入 recon3d-core-1.0.3.tkplugin 并安装，再导入重建运行时 recon3d-lightmesh-1.2.0.tkdep（约 285.7 MB，含 Brush 3DGS 渲染器与轻量网格引擎）；照片级 3DGS 需 NVIDIA 显卡（GTX 1060 6GB 可跑），失败时自动降级为轻量网格。
5. 首次运行若提示“未知发布者”，选择“更多信息 → 仍要运行”；详细操作见 windows/使用说明.txt。

## v3.3.8 更新摘要

### v3.3.8（2026-12-31）
- 3D复原新增「视频文件…」输入：可直接选择手机 / 相机 / 无人机录制的 MP4 / MOV / MKV / AVI / WebM 视频（inputKind=video），按档位自动抽帧（标准 2.5 fps 最多 60 帧、精细 3 fps 最多 96 帧、草稿档沿用标准抽帧）并剔除模糊帧后进入 COLMAP + Brush 3DGS / 轻量网格流程。
- 修复图片集输入在特征匹配阶段引用未定义变量（cap）导致失败的问题。
- 核心插件 1.0.3（输入校验与任务参数支持视频文件）；重建运行时 1.2.0（视频输入支持与上述修复，约 285.7 MB）；安卓版保持 v1.8.0（手机做笔录）。
- 同步发布 Win7 兼容版 / UOS 兼容版 / 简易版 v3.3.8（同步版本号；视频输入与 3D 重建引擎需标准版并安装运行时）。

### v3.3.7（2026-12-31）
- 新增顶部「样本标注」页：内嵌开源图像标注工具 ytlabel v4.0（宇图瑞视，MIT License，源码位于 ytlabel/）。点击「打开样本标注窗口」后在后台线程启动本地服务（127.0.0.1，优先端口 9924），以独立子窗口打开标注台；支持图片文件夹、视频抽帧、LabelMe 数据集导入，矩形 / 多边形标注与标签管理（预置 fire / smoke / person / vehicle / ebike / other），可配置本地或私有 OpenAI 兼容视觉大模型 API 做 AI 自动标注（结果需人工复核），一键导出 YOLO 数据集（训练 / 验证 / 测试比例可调）；数据保存在用户数据目录 ytlabel/ 下，不联网上传。
- 配套训练可使用开源 ytstudio（YOLOv8 / YOLO11 / YOLO26，支持 ONNX / RKNN 导出）；训练权重涉及 Ultralytics（AGPL-3.0）许可。
- 同步发布 Win7 兼容版 / UOS 兼容版 / 简易版 v3.3.8（同步版本号；样本标注仅标准版提供）；安卓版保持 v1.6.0。

### v3.3.6（2026-12-31）
- 3D复原接入照片级 3DGS（Brush 3D 高斯泼溅）：重建模式新增「照片级 3DGS」（草稿约 4–6 分钟 / 8k 步 / 80k splat，标准约 12–18 分钟 / 20k 步 / 200k splat，精细约 25 分钟 / 30k 步 / 250k splat；GTX 1060 6GB 可跑；约 200k splat 模型约 47 MB），未附带 Brush 或训练失败自动降级为轻量网格；模型库新增 3DGS 模型，查看器升级为 WebGL2 实时 3DGS 渲染（拖拽旋转 / 右键或 Shift 平移 / 滚轮缩放 / 双击或按钮重置到现场照片视角 / 自动旋转 / 导出截图），初始视角对齐现场照片。
- 核心插件 1.0.2（任务参数新增重建模式、运行时预检识别 Brush）；重建运行时 1.2.0（约 285.7 MB，内附 Brush 3DGS 渲染器与轻量网格引擎）。
- 同步发布 Win7 兼容版 / UOS 兼容版 / 简易版 v3.3.8（同步版本号、3DGS 查看器与接口；不含视频分析与 3D 重建引擎运行时）。安卓版保持 v1.6.0。

### v3.3.8（2026-12-30）
- 手机视频同步到项目视频（配套安卓版 v1.5.0「现场视频」）：电脑端打开 / 导入 / 保存含 `appMeta.mobile.videos` 的项目时，除原有照片、关键点语音、手机视频写入素材库外，新增将手机视频按 id 去重写入项目 `videos` 目录（文件名 `手机视频_<id>_<名称>.mp4` 等），「项目视频」列表可直接选择并用于视频分析与声音分析（声音分析需要视频带音轨）；重复打开 / 导入不重复写入；返回 `mobileVideoSync`（added / skipped）。
- 配套安卓版 v1.5.0：项目内新增「视频」标签，可拍摄（约 30 秒内）或从相册选择短视频（mp4 / mov / webm / 3gp / mkv，单条 ≤ 20MB），保存在 `appMeta.mobile.videos`；可播放预览、填写说明、删除，记录报告附现场视频清单；随 .fsp / 局域网共享回传电脑端后自动进素材库并同步到项目视频。
- 同步发布 Win7 兼容版 / UOS 兼容版 / 简易版 v3.3.8（为版本号与文档同步，功能不变，均不含视频分析及其依赖）；Win7 尚未在真机完成最终验收，UOS 已在银河麒麟 V10 SP1 2203（龙芯 3A5000）真机验证。

### v3.3.4（2026-12-30）
- 视频声音分析（PyAV 解码音轨、波形 / 响度 dBFS 曲线、突发峰值事件、导出 WAV、试听前后 2 秒 / 只听声音）；画面亮度 / 灯光波动异常辅助（亮度突变、全黑、过曝、灯光闪烁）；生成记录图片来源开关（按告警 / 按检出 / 告警+检出）；视频分析界面折叠优化。

### v3.3.3（2026-12-29）
- 视频分析模型分离与按需加载、双时间口径、重点区域分型、场景预设、告警联动跳帧与大图缩放 / 前 3 秒回放、进度条同步与截图修复；新增 Windows 简易版；UOS 修复 GTK / WebKit 兼容问题并在银河麒麟 V10 SP1 2203（龙芯 3A5000）真机验证。

### v3.3.2（2026-12-28）
- 火灾时间线单输入框自动分隔显示、默认日期取火灾当天；询问 / 勘验笔录问答回车跳转与文稿模式；图绘旋转 / 复制按钮；报告图片「入报告」勾选；Win7 兼容版与 UOS 兼容版首次发布。

## 验证与构建说明

- 各交付文件校验值见 checksums.txt；v3.3.8 标准版 exe 已完成成品自检（appVersion 3.3.8、渲染、统计 / 时间线 / 笔录 / 视频分析报告 Word·PDF 导出、视频模型推理与 OCR、音频解析 depsOk/analyzeOk=true）。
- 手机视频同步到项目视频：`test_mobile_material_import.py` 22/22 通过，新增 `_test_mobile_video_project_sync.py` 9/9 通过（写入 / 去重 / 项目视频列表 / 幂等）。
- Win7 兼容版 exe / UOS 兼容版 / 简易版已完成版本号与文档同步并通过本地构建；Win7 尚未在真机上完成最终验收；UOS 兼容版已在银河麒麟 V10 SP1 2203（龙芯 3A5000）真机验证，详见各分支使用说明。

## 开源致谢与版权

- 本项目版权：© 2026 特控-刘灿。保留所有权利。本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。
- openPlan3D（MIT License，Copyright (c) 2026 theLodgeStudio，https://github.com/laanlabs/openPlan3D）：门窗开洞、2D 画布交互与 263 种组件库参考；合并版包含其 3D 运行时。许可证全文见 licenses/openPlan3D-MIT.txt 与 windows/版权与开源声明.txt。
- 其他开源组件：PyWebView（BSD-3-Clause）、Pillow（MIT-CMU）、openpyxl（MIT）、cryptography（Apache-2.0 / BSD-3-Clause）、pystray（LGPL-3.0）、ONNX Runtime（MIT）、OpenCV（Apache-2.0）、NumPy（BSD-3-Clause）、PyAV（BSD-3-Clause，内置 FFmpeg）、RapidOCR / rapidocr_onnxruntime（Apache-2.0，依赖 pyclipper MIT、Shapely BSD-3-Clause、PyYAML MIT、six MIT、tqdm MIT / MPL-2.0）、Python（PSF License）、Microsoft Edge WebView2 Runtime；UOS 版另含 GTK3 / WebKit2GTK / PyGObject。
- 视频分析模型：fire_smoke_r3_e6_final_768_fp32.onnx 取自 Supakorn289/fire-smoke-detection-r3e6 v1.0.0-r3e6（该仓库未声明整体许可；权重由 Ultralytics YOLOv8 训练，遵循 AGPL-3.0）；fire_smoke_yolo26n_640.onnx 取自 Ilker-Findik/FireDetection v0.2.0（仓库 MIT；权重由 Ultralytics 训练，遵循 AGPL-3.0）；person_vehicle_yolo11s_640.onnx 为 Ultralytics YOLO11s COCO 导出（AGPL-3.0）。模型文件按原样随程序内置，仅用于火焰 / 烟雾与人员车辆辅助识别。
- 本软件为离线绘图、统计、时间线、笔录、视频与声音分析、3D 示意辅助工具，默认不联网、不上传任何数据；检测、声音分析与 3D 示意结果仅作辅助参考，不能替代现场判断；3D 模型不作为测量、损失核定或鉴定依据。询问 / 勘验笔录仅提供格式与本地导出，签名、捺印与日期由打印后手写。

---
