# 特控火调勘查通 · 编译产物发布

> © 2026 刘灿  
> 本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。  
> 版权声明：© 2026 特控-刘灿。保留所有权利。

当前版本：**v3.3.2**（Windows 10 / 11 64 位标准版；另提供 Win7 兼容版与统信 UOS / 龙芯兼容版，均完全离线运行）

本仓库仅公开发布编译后的可运行成果、兼容版离线包、插件包、使用说明与版权文档。

## 下载内容

| 文件 | 说明 | 位置 |
| --- | --- | --- |
| tekong-fireline-offline-v3.3.2.exe | Windows 10/11 标准版单文件（约 205.4 MB）：全功能，含视频分析（三款 ONNX 模型内置）、火灾素材库、插件框架与「3D复原」、项目/软件锁定、时间线、笔录、统计、内置 3D 预览与后台托盘 | GitHub Releases v3.3.2 附件；Gitee 发行版为 .001 – .003 三个分卷 + merge-gitee-parts.bat |
| tekong-fireline-offline-win64-with-3d-v3.3.2.zip | 含 openPlan3D 3D 户型运行时（约 287.8 MB），解压后保持 openplan3d_runtime 与 exe 同目录 | GitHub Releases v3.3.2 附件；Gitee 发行版为 .001 – .004 四个分卷 + merge-gitee-parts.bat |
| tekong-fireline-offline-win7-v3.3.2.exe | Win7 兼容版（约 15.6 MB）：Windows 7 SP1 / 10 / 11 64 位，需 .NET Framework 4.6.2+ 与 WebView2 Runtime 109；保留图绘、时间线、笔录、统计、素材库、锁定、局域网与内置 3D 预览；不含视频分析、3D复原、3D 户型与拖拽导入 | Release 附件；官网下载区也可直接下载 |
| tekong-fireline-offline-uos-v3.3.2.zip | UOS / 龙芯兼容版离线包（约 1.5 MB）：统信 UOS V20 / 深度 / Debian 系 Linux 64 位（LoongArch64 / x86_64），需 Python 3.7+、GTK3、WebKit2GTK 4.0 或 4.1、PyGObject 与 Pillow；纯 Python 依赖内置；不含视频分析、3D复原、3D 户型与系统托盘 | Release 附件；官网下载区也可直接下载 |
| recon3d-core-1.0.0.tkplugin | 「3D建模还原」核心插件包（约 9 KB）：设置 → 插件管理导入安装后启用「3D复原」页 | Release 附件；本仓库 windows/plugins/recon3d-core-1.0.0.tkplugin |
| tekong-fireline-offline-manual-v3.3.2.txt | 完整功能、快捷键与注意事项 | Release 附件；本仓库 windows/使用说明.txt |
| tekong-fireline-offline-copyright-v3.3.2.txt | 版权声明、第三方开源许可与模型许可披露 | Release 附件；本仓库 windows/版权与开源声明.txt |
| tekong-fireline-offline-src-v3.3.2.zip | 源码包（含 GitHub Actions 流水线、3 个内置模型与插件源码，约 79.9 MB） | Release 附件 |
| checksums.txt | 交付文件 SHA256 校验值 | 本仓库根目录 |

> **Gitee 发行版分卷说明**：Gitee 单个发行版附件上限为 100 MB，因此标准版 exe 拆分为 3 个分卷（约 68.5 MB / 个），含 3D 户型合并包拆分为 4 个分卷（约 71.9 MB / 个）。请将所需文件的分卷与 merge-gitee-parts.bat 下载到同一文件夹，双击 bat 合并为完整文件后再使用（合并后 SHA256 见 checksums.txt）。Win7 兼容版、UOS 兼容版、文档、插件与源码包均为单文件，无需分卷。Gitee 空间配额有限，仅保留最新 v3.3.2；旧版本附件归档在 GitHub Releases。

**发行版页面**
- GitHub Releases：https://github.com/ichq1069/tekong-fireline-offline/releases/tag/v3.3.2
- Gitee 发行版：https://gitee.com/tz520/tekong-fireline-offline/releases/tag/v3.3.2
- 官网：https://tf-set.space.mcode.cn

## 安装与使用

1. Windows 10 / 11 64 位下载标准版 exe 直接双击运行；需要「3D户型」时下载含 3D 户型合并包并解压，保持 openplan3d_runtime 与 exe 同目录。
2. Windows 7 使用 Win7 兼容版，需先安装 .NET Framework 4.6.2+（推荐 4.8）与 Microsoft Edge WebView2 Runtime 109。
3. UOS / 龙芯电脑解压 UOS 离线包，在终端执行 `bash diagnose_uos.sh` 检查环境，再执行 `bash start_uos.sh` 启动；系统需 GTK3、WebKit2GTK 4.0 或 4.1、PyGObject 与 Pillow。
4. 使用 3D 建模还原插件时，在「设置 → 插件管理」导入 recon3d-core-1.0.0.tkplugin 并安装；GPU 重建运行时包（.tkdep）另行分发。
5. 首次运行若提示“未知发布者”，选择“更多信息 → 仍要运行”；详细操作见 windows/使用说明.txt。

## v3.3.2 更新摘要

### v3.3.2（2026-12-28）
- 火灾时间线：单输入框输入数字自动分隔显示为「月-日 时:分:秒.毫秒」，新增事件默认日期取火灾当天（优先勘验接警 / 勘验时间，其次询问时间）。
- 询问 / 勘验笔录：问答回车跳转（问→答→下一条问）与「文稿模式」（一行一问、一行一答，Enter 自动补前缀，软换行不算新问答）；添加问答后自动居中高亮。
- 图绘：对象快捷操作新增「复制」按钮；选中单个可旋转对象时在选中框下方显示旋转按钮（拖动旋转，Shift 每 15° 吸附），右下角外侧显示复制按钮（避让拉伸手柄）；组件放置一个后自动选中并回到选择模式；方位图组件预览尺寸修正（住宅小区等预览与放置一致）。
- 视频分析 / 素材：单帧辅助检测、时序确认优化（高分直报 / 断轨续接 / 中心距匹配 / 同位置去重 / raw 模式剔除误报）、时间轴缩略图接口与相关稳定性改进；记录图片新增「入报告」勾选（默认全选 / 全不选），报告预览与 Word / PDF 导出只写入所选截图并注明手动选择张数，告警记录与结果目录保留全部图片。
- 新增 Win7 兼容版（Python 3.8 + pywebview 4.4.1，不含视频分析 / 3D复原 / 3D 户型）与 UOS / 龙芯兼容版（Linux GTK + WebKit2GTK 4.0/4.1，按系统自动选择 pywebview 4.3.2 / 4.4.1）。

### v3.3.1（2026-12-28）
- 时间线单输入框固定 8–13 位数字（下方显示中文单位换算）；方位图组件预览尺寸修正；问答添加居中。

### v3.3.0（2026-12-28）
- 项目锁定与软件锁定：项目密码 / 安全问题解锁与重新锁定；软件启动 / 托盘 / 手动锁屏，安全问题重置；密码与答案加盐哈希保存。

### v3.2.1 / v3.2.0（2026-12-28）
- 插件管理界面优化；新增插件框架（.tkplugin / .tkdep Ed25519 + SHA-256 校验、系统预检、安装启用停用回滚卸载、运行时冒烟测试）；「3D复原」页、.tkcap / 图片集重建任务、模型库与离线 PLY 查看器；数据库新增 recon_jobs / recon_models 表。

## 验证与构建说明

- 各交付文件校验值见 checksums.txt；v3.3.2 标准版 exe 已完成成品自检（版本、渲染、统计 / 时间线 / 笔录 / 视频分析报告 Word·PDF 导出、视频模型推理与 OCR）。
- Win7 兼容版 exe / UOS 兼容版已通过本地自动化测试；Win7 与 UOS 尚未在对应真机上完成最终验收，详见各分支使用说明。

## 开源致谢与版权

- 本项目版权：© 2026 特控-刘灿。保留所有权利。本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。
- openPlan3D（MIT License，Copyright (c) 2026 theLodgeStudio，https://github.com/laanlabs/openPlan3D）：门窗开洞、2D 画布交互与 263 种组件库参考；合并版包含其 3D 运行时。许可证全文见 licenses/openPlan3D-MIT.txt 与 windows/版权与开源声明.txt。
- 其他开源组件：PyWebView（BSD-3-Clause）、Pillow（MIT-CMU）、openpyxl（MIT）、cryptography（Apache-2.0 / BSD-3-Clause）、pystray（LGPL-3.0）、ONNX Runtime（MIT）、OpenCV（Apache-2.0）、NumPy（BSD-3-Clause）、RapidOCR / rapidocr_onnxruntime（Apache-2.0，依赖 pyclipper MIT、Shapely BSD-3-Clause、PyYAML MIT、six MIT、tqdm MIT / MPL-2.0）、Python（PSF License）、Microsoft Edge WebView2 Runtime；UOS 版另含 GTK3 / WebKit2GTK / PyGObject。
- 视频分析模型：fire_smoke_r3_e6_final_768_fp32.onnx 取自 Supakorn289/fire-smoke-detection-r3e6 v1.0.0-r3e6（该仓库未声明整体许可；权重由 Ultralytics YOLOv8 训练，遵循 AGPL-3.0）；fire_smoke_yolo26n_640.onnx 取自 Ilker-Findik/FireDetection v0.2.0（仓库 MIT；权重由 Ultralytics 训练，遵循 AGPL-3.0）；person_vehicle_yolo11s_640.onnx 为 Ultralytics YOLO11s COCO 导出（AGPL-3.0）。模型文件按原样随程序内置，仅用于火焰 / 烟雾与人员车辆辅助识别。
- 本软件为离线绘图、统计、时间线、笔录、视频分析与 3D 示意辅助工具，默认不联网、不上传任何数据；检测与 3D 示意结果仅作辅助参考，不能替代现场判断；3D 模型不作为测量、损失核定或鉴定依据。询问 / 勘验笔录仅提供格式与本地导出，签名、捺印与日期由打印后手写。

---
