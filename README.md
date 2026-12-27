# 特控火调勘查通 · 编译产物发布

> © 2026 刘灿  
> 本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。  
> 版权声明：© 2026 特控-刘灿。保留所有权利。

当前版本：**v3.2.0**（Windows 10 / 11 64 位，完全离线运行，依赖系统 Microsoft Edge WebView2 Runtime）

本仓库仅公开发布编译后的可运行成果、离线插件包、使用说明与版权文档；源代码另行保存在私有仓库，不在本仓库公开。

## 下载内容

| 文件 | 说明 | 位置 |
| --- | --- | --- |
| tekong-fireline-offline-v3.2.0.exe | 精简版单文件（约 195.8 MB）：平面图 / 方位图、火灾时间线、询问笔录 / 勘验笔录、内置 3D 预览、火灾损失统计表、视频分析（三款 ONNX 模型已内置）、火灾素材库、项目绑定文件夹、插件框架与「3D复原」页、程序数据库 / 自动存储 / 局域网共享、后台托盘，不依赖 openPlan3D 运行时 | GitHub Releases v3.2.0 附件（因 exe 超过 GitHub 100 MB 仓库文件上限，不放入仓库）；Gitee 发行版为 .001 – .003 三个分卷 + merge-gitee-parts.bat |
| tekong-fireline-offline-win64-with-3d-v3.2.0.zip | 含 openPlan3D 3D 户型运行时（约 274.4 MB），解压后保持 openplan3d_runtime 与 exe 同目录 | GitHub Releases v3.2.0 附件（单文件）；Gitee 发行版为 .001 – .004 四个分卷 + merge-gitee-parts.bat |
| recon3d-core-1.0.0.tkplugin | 「3D建模还原」核心插件包（M1 插件框架，约 9 KB）：在「设置 → 插件管理」导入安装后启用「3D复原」页；GPU 重建运行时包（.tkdep）为独立开发项，另行分发 | Release 附件；本仓库 windows/plugins/recon3d-core-1.0.0.tkplugin |
| tekong-fireline-offline-manual-v3.2.0.txt | 完整功能、快捷键与注意事项 | Release 附件；本仓库 windows/使用说明.txt |
| tekong-fireline-offline-copyright-v3.2.0.txt | 版权声明、第三方开源许可与模型许可披露 | Release 附件；本仓库 windows/版权与开源声明.txt |
| tekong-fireline-offline-src-v3.2.0.zip | 源码包（含 GitHub Actions 流水线、3 个内置模型与即用插件源码，约 76.1 MB） | Release 附件 |
| checksums.txt | 交付文件 SHA256 校验值 | 本仓库根目录 |

> **Gitee 发行版分卷说明**：Gitee 单个发行版附件上限为 100 MB，因此单文件 exe 拆分为 3 个分卷（约 65.3 MB / 个），含 3D 户型合并包拆分为 4 个分卷（约 68.6 MB / 个）。请将所需文件的分卷与 merge-gitee-parts.bat 下载到同一文件夹，双击 bat 合并为完整文件后再使用（合并后的 SHA256 见 checksums.txt）。GitHub Releases 中为可直接下载的完整单文件。核心插件包体积很小，GitHub 与 Gitee 发行版均提供完整单文件。

**发行版页面**
- GitHub Releases：https://github.com/ichq1069/tekong-fireline-offline/releases/tag/v3.2.0
- Gitee 发行版：https://gitee.com/tz520/tekong-fireline-offline/releases/tag/v3.2.0

## 安装与使用

1. 下载单文件 exe 后直接双击运行，无需安装、无需联网。
2. 使用含 3D 户型包时，请下载合并 zip 并解压，保持 openplan3d_runtime 文件夹与 exe 位于同一目录。
3. 使用 3D 建模还原插件时，在「设置 → 插件管理」导入 recon3d-core-1.0.0.tkplugin 并安装；核心插件可在普通电脑查看已有模型与发起任务，GPU 重建能力需另行安装重建运行时包（.tkdep）。
4. 系统需为 Windows 10 / 11 64 位，并自带 Microsoft Edge WebView2 Runtime（Windows 11 通常已内置；Windows 10 若缺失请安装 WebView2 Runtime）。
5. 首次运行若提示“未知发布者”，选择“更多信息 → 仍要运行”。
6. 详细操作见 windows/使用说明.txt。

## v3.2.0 更新摘要（相对 v3.1.1 的主要变化）

### v3.1.2（2026-12-28）
- 方位图组件尺寸紧凑化、矩形四角/四边缩放、组件旋转/镜像、文字引线直接编辑与对象层级调整。
- 询问笔录底部添加问答、抬头模板可视化编辑与实时预览；草稿恢复去重；品牌统一为 Teko（特控）· TF‑SET；视频报告与关于弹窗升级；配对令牌、安全加固与依赖许可证补全。

### v3.1.3（2026-12-28）
- 新增项目级「火灾素材」模块：文件/文件夹/拖拽导入、内置与自定义分类、格式筛选、搜索、预览/打开、批量设置分类、批量删除与模板批量重命名。
- 视频分析支持从素材库选择视频来源；页面底部新增视频帧进度条（拖拽、按帧号或百分比跳转与取帧）。

### v3.1.4（2026-12-28）
- 新增整体项目文件绑定指定文件夹：.fsp 自动同步，素材与元数据自动迁移/迁回；同一文件夹不可重复绑定。
- 素材新增内容与拍摄方向记录（10 个方向，支持批量设置/清除）；批量重命名新增 {content}、{dir} 及中文别名变量。

### v3.2.0（2026-12-28）
- 新增插件框架：.tkplugin 核心插件包 / .tkdep 重建运行时包离线导入，Ed25519 签名 + SHA-256 清单校验，系统配置预检（Windows/CPU/内存/磁盘/NVIDIA 显卡/显存/算力/驱动），安装、启用、停用、回滚、卸载；运行时首次启用执行依赖冒烟测试，失败自动回滚；支持 .001 分卷运行时包合并导入。
- 新增「3D建模还原」核心插件（M1）与「3D复原」页：支持 .tkcap 采集包 / 图片文件夹输入、质量档位与比例标尺、重建任务协议（进度/日志/取消）、模型登记与模型库。
- 新增离线 3D 查看器：PLY 点云 Canvas 预览（旋转/平移/缩放/自动旋转/截图）或缩略图显示，展示比例标定状态与示意模型免责声明；数据库新增 recon_jobs / recon_models 表。
- M2 GPU 重建运行时引擎（COLMAP + gsplat + 便携 PyTorch CUDA）与安卓采集端 .tkcap 导出模块按方案独立开发，当前版本未随主程序打包。

## 验证与构建说明

- 各交付文件校验值见 checksums.txt；单文件 exe 已完成成品自检（含版本、渲染、导出、视频分析模型与 OCR）。
- 源码包包含完整 web 前端、Python 后端、插件框架、核心插件源码、离线包签名构建工具、GitHub Actions 构建流水线与 3 个内置 ONNX 模型，可按 README 在本地或 GitHub Actions 构建。

## 开源致谢与版权

- 本项目版权：© 2026 特控-刘灿。保留所有权利。
- 本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。
- openPlan3D（MIT License，Copyright (c) 2026 theLodgeStudio，https://github.com/laanlabs/openPlan3D）：门窗开洞、2D 画布交互与 263 种组件库参考；合并版包含其 3D 运行时。许可证全文见 licenses/openPlan3D-MIT.txt 与 windows/版权与开源声明.txt。
- 其他开源组件：PyWebView（BSD-3-Clause）、Pillow（MIT-CMU）、openpyxl（MIT）、cryptography（Apache-2.0 / BSD-3-Clause）、pystray（LGPL-3.0）、ONNX Runtime（MIT）、OpenCV（Apache-2.0）、NumPy（BSD-3-Clause）、RapidOCR / rapidocr_onnxruntime（Apache-2.0，依赖 pyclipper MIT、Shapely BSD-3-Clause、PyYAML MIT、six MIT、tqdm MIT / MPL-2.0）、Python（PSF License）、Microsoft Edge WebView2 Runtime。
- 视频分析模型：fire_smoke_r3_e6_final_768_fp32.onnx 取自 Supakorn289/fire-smoke-detection-r3e6 v1.0.0-r3e6（该仓库未声明整体许可；权重由 Ultralytics YOLOv8 训练，遵循 AGPL-3.0）；fire_smoke_yolo26n_640.onnx 取自 Ilker-Findik/FireDetection v0.2.0（仓库 MIT；权重由 Ultralytics 训练，遵循 AGPL-3.0）；person_vehicle_yolo11s_640.onnx 为 Ultralytics YOLO11s COCO 导出（AGPL-3.0）。模型文件按原样随程序内置，仅用于火焰 / 烟雾与人员车辆辅助识别，用户可自行替换为其它 ONNX 模型。
- 本软件为离线绘图、统计、时间线、笔录、视频分析与 3D 示意辅助工具，默认不联网、不上传任何数据；视频检测与 3D 示意模型结果仅作辅助参考，不能替代现场判断；3D 模型不作为测量、损失核定或鉴定依据。询问 / 勘验笔录仅提供格式与本地导出，签名、捺印与日期由打印后手写。本软件为测试离线版，请注意信息保密。

---
如果需要源码或参与协作，请联系作者；本仓库不提供源代码。
