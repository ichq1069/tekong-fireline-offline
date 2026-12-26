# 特控火线辅助工具—离线版 · 编译产物发布

> © 2026 刘灿  
> 本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。  
> 版权声明：© 2026 特控-刘灿。保留所有权利。

当前版本：**v2.7.0**（Windows 10 / 11 64 位，完全离线运行，依赖系统 Microsoft Edge WebView2 Runtime）

本仓库仅公开发布编译后的可运行成果、使用说明与版权文档；源代码另行保存在私有仓库，不在本仓库公开。

## 下载内容

| 文件 | 说明 | 位置 |
| --- | --- | --- |
| `tekong-fireline-offline-v2.7.0.exe` | 精简版单文件（约 109.3 MB）：火灾图绘（平面图 / 方位图）、内置 3D 预览、火灾损失统计表、视频分析（ONNX 火焰 / 烟雾检测，模型已内置），不依赖 openPlan3D 运行时 | GitHub Releases `v2.7.0` 附件（因 exe 超过 GitHub 100 MB 仓库文件上限，不再放入仓库）；Gitee 发行版为 `.001 / .002` 两个分卷 + `merge-gitee-parts.bat` |
| `tekong-fireline-offline-win64-with-3d-v2.7.0.zip` | 含 openPlan3D 3D 户型运行时（约 187.9 MB），解压后保持 `openplan3d_runtime` 与 exe 同目录 | GitHub Releases `v2.7.0` 附件（单文件）；Gitee 发行版为 `.001 / .002 / .003` 三个分卷 + `merge-gitee-parts.bat` |
| `tekong-fireline-offline-manual-v2.7.0.txt` | 完整功能、快捷键与注意事项 | Release 附件；本仓库 `windows/使用说明.txt` |
| `tekong-fireline-offline-copyright-v2.7.0.txt` | 版权声明与第三方开源许可说明（含 ONNX 模型许可披露） | Release 附件；本仓库 `windows/版权与开源声明.txt` |
| `tekong-fireline-offline-src-v2.7.0.zip` | 源码包（含 GitHub Actions 流水线、内置模型） | Release 附件 |
| `checksums.txt` | 交付文件 SHA256 校验值 | 本仓库根目录 |

> **Gitee 发行版分卷说明**：Gitee 单个发行版附件上限为 100 MB，因此单文件 exe 拆分为 2 个分卷（约 54.6 MB / 个），含 3D 户型合并包拆分为 3 个分卷（约 62.6 MB / 个）。请将所需文件的分卷与 `merge-gitee-parts.bat` 下载到同一文件夹，双击 bat 合并为完整文件后再使用（合并后的 SHA256 见 `checksums.txt`）。GitHub Releases 中为可直接下载的完整单文件。

**发行版页面**
- GitHub Releases：https://github.com/ichq1069/tekong-fireline-offline/releases/tag/v2.7.0
- Gitee 发行版：https://gitee.com/tz520/tekong-fireline-offline/releases/tag/v2.7.0

## 安装与使用

1. 下载单文件 exe 后直接双击运行，无需安装、无需联网。
2. 使用含 3D 户型包时，请下载合并 zip 并解压，保持 `openplan3d_runtime` 文件夹与 exe 位于同一目录。
3. 系统需为 Windows 10 / 11 64 位，并自带 Microsoft Edge WebView2 Runtime（Windows 11 通常已内置；Windows 10 若缺失请安装 WebView2 Runtime）。
4. 首次运行若提示“未知发布者”，选择“更多信息 → 仍要运行”。
5. 详细操作见 `windows/使用说明.txt`。

## v2.7.0 更新摘要

- **视频分析模块（新增）**：顶部或首页「视频分析」进入，基于轻量 ONNX 模型（ONNX Runtime CPU 推理 + OpenCV 解码，完全离线）对本地视频文件、RTSP / HTTP 视频流或摄像头画面进行火焰 / 烟雾检测，模型已内置于 exe。
- **时序确认**：支持 TPT 持续性（室内推荐）、AVT 面积变化（室外推荐）、自动（TPT）与关闭；按轨迹跟踪过滤单帧误报，可调置信度阈值、采样帧率、窗口帧数、TPT 命中比例、AVT 面积阈值与告警截图保存。
- **后台与告警**：分析在后台线程运行，窗口隐藏到托盘后继续分析，发现火情弹出托盘气泡通知；实时显示标注画面、进度条、状态统计与告警记录表。
- **结果输出**：保存到 `<项目文件夹>/视频分析/<时间>_<视频名>/`（未打开项目时保存到 `%LOCALAPPDATA%\FireSceneDrawideo_results\`），含 `report.json`、`events.csv` 与告警标注截图 `snapshots/`。
- **许可披露**：视频分析默认模型取自 Ilker-Findik/FireDetection v0.2.0（仓库 MIT 许可；权重由 Ultralytics 训练，相关权重遵循 AGPL-3.0），用户可自行替换其它 ONNX 模型；检测结果仅作辅助参考。
- 保留 v2.6.0 后台托盘运行、v2.5.0 3D 预览门窗与家具细节、v2.0–v2.4 火灾项目 / 火灾图绘 / 3D 预览 / 火灾损失统计表全部功能。

## 验证与构建说明

- 本版本已通过开发版自检、单文件 exe 成品自检（版本资源 2.7.0.0，ONNX Runtime 1.31.1 / OpenCV 5.0.0 依赖正常、模型内置加载成功、打包后推理探测通过）、视频分析界面端到端测试（视频加载 / 分析 / 告警记录 / 结果文件）、视频分析后端专项测试（异常输入 / AVT 模式 / 中途停止），以及 v2.5 / v2.6 回归测试（托盘后台、统计折算规则、3D 预览）。
- 各交付文件校验值见 `checksums.txt`。

## 开源致谢与版权

- 本项目版权：© 2026 特控-刘灿。保留所有权利。
- 本产品由开源程序为基础，作者使用AI辅助设计编译完成。
- openPlan3D（MIT License，Copyright (c) 2026 theLodgeStudio，https://github.com/laanlabs/openPlan3D）：门窗开洞、2D 画布交互与 263 种组件库参考；合并版包含其 3D 运行时。许可证全文见 `licenses/openPlan3D-MIT.txt` 与 `windows/版权与开源声明.txt`。
- 其他开源组件：PyWebView（BSD-3-Clause）、Pillow（MIT-CMU）、openpyxl（MIT）、pystray（LGPL-3.0）、ONNX Runtime（MIT）、OpenCV（Apache-2.0）、NumPy（BSD-3-Clause）、Python（PSF License）、Microsoft Edge WebView2 Runtime。
- 视频分析默认模型：Ilker-Findik/FireDetection v0.2.0（仓库 MIT 许可；权重由 Ultralytics 训练，相关权重遵循 AGPL-3.0）。
- 本软件为离线绘图、统计与视频分析辅助工具，不上传任何数据；视频检测结果仅作辅助参考，不能替代现场判断。

---
如果需要源码或参与协作，请联系作者；本仓库不提供源代码。
