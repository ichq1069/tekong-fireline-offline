# 特控火调勘查通 · 编译产物发布

> © 2026 刘灿  
> 本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。  
> 版权声明：© 2026 特控-刘灿。保留所有权利。

当前版本：**v3.1.1**（Windows 10 / 11 64 位，完全离线运行，依赖系统 Microsoft Edge WebView2 Runtime）

本仓库仅公开发布编译后的可运行成果、使用说明与版权文档；源代码另行保存在私有仓库，不在本仓库公开。

## 下载内容

| 文件 | 说明 | 位置 |
| --- | --- | --- |
| tekong-fireline-offline-v3.1.1.exe | 精简版单文件（约 195.3 MB）：平面图 / 方位图、火灾时间线、询问笔录 / 勘验笔录、内置 3D 预览、火灾损失统计表、视频分析（三款 ONNX 模型已内置）、程序数据库 / 自动存储 / 局域网共享、后台托盘，不依赖 openPlan3D 运行时 | GitHub Releases v3.1.1 附件（因 exe 超过 GitHub 100 MB 仓库文件上限，不放入仓库）；Gitee 发行版为 .001 – .003 三个分卷 + merge-gitee-parts.bat |
| tekong-fireline-offline-win64-with-3d-v3.1.1.zip | 含 openPlan3D 3D 户型运行时（约 273.7 MB），解压后保持 openplan3d_runtime 与 exe 同目录 | GitHub Releases v3.1.1 附件（单文件）；Gitee 发行版为 .001 – .004 四个分卷 + merge-gitee-parts.bat |
| tekong-fireline-offline-manual-v3.1.1.txt | 完整功能、快捷键与注意事项 | Release 附件；本仓库 windows/使用说明.txt |
| tekong-fireline-offline-copyright-v3.1.1.txt | 版权声明、第三方开源许可与模型许可披露（含 r3e6、YOLO11s、RapidOCR） | Release 附件；本仓库 windows/版权与开源声明.txt |
| tekong-fireline-offline-src-v3.1.1.zip | 源码包（含 GitHub Actions 流水线与 3 个内置模型，约 75.8 MB） | Release 附件 |
| checksums.txt | 交付文件 SHA256 校验值 | 本仓库根目录 |

> **Gitee 发行版分卷说明**：Gitee 单个发行版附件上限为 100 MB，因此单文件 exe 拆分为 3 个分卷（约 65.1 MB / 个），含 3D 户型合并包拆分为 4 个分卷（约 68.4 MB / 个）。请将所需文件的分卷与 merge-gitee-parts.bat 下载到同一文件夹，双击 bat 合并为完整文件后再使用（合并后的 SHA256 见 checksums.txt）。GitHub Releases 中为可直接下载的完整单文件。

**发行版页面**
- GitHub Releases：https://github.com/ichq1069/tekong-fireline-offline/releases/tag/v3.1.1
- Gitee 发行版：https://gitee.com/tz520/tekong-fireline-offline/releases/tag/v3.1.1

## 安装与使用

1. 下载单文件 exe 后直接双击运行，无需安装、无需联网。
2. 使用含 3D 户型包时，请下载合并 zip 并解压，保持 openplan3d_runtime 文件夹与 exe 位于同一目录。
3. 系统需为 Windows 10 / 11 64 位，并自带 Microsoft Edge WebView2 Runtime（Windows 11 通常已内置；Windows 10 若缺失请安装 WebView2 Runtime）。
4. 首次运行若提示“未知发布者”，选择“更多信息 → 仍要运行”。
5. 启动时先显示加载页，随后弹出欢迎页提示「本软件为测试离线版，请注意信息保密。」；点击「进入火灾项目首页」继续。
6. 详细操作见 windows/使用说明.txt。

## v3.1.1 更新摘要（相对 v2.9.0 的主要变化）

### v3.0.0（2026-12-27）
- 正式更名「特控火调勘查通」：项目整体保存到本机 SQLite 程序数据库 %LOCALAPPDATA%\FireSceneDraw\tekong_fire.db；修改自动保存、退出自动保存、内容未改动不重复存储；每个项目保留最近 5 次发生改动的存储记录并可恢复；「设置」提供自动存储开关、手动保存、项目文件 .fsp 导入导出；单实例运行。
- 局域网共享（默认关闭）：开启后同网电脑可在「局域网空间」发现并导入共享项目，版本号乐观锁防止覆盖并记录改动日志。
- 询问笔录增强：左侧「笔录人员」列表、同一人员自动编号第 N 次与「同人再次询问」、18 位身份证号自动识别年龄 / 性别 / 出生日期、全国省市区县地名全称补全、现住址复用「同户籍所在地」、左侧输入与右侧版式预览实时同步。

### v3.0.1（2026-12-27）
- 时间线支持「月-日 时:分:秒.毫秒」六段输入与日期时间选择器；修改后自动按时间排序。
- 询问 / 勘验笔录预览改为 A4 分页渲染，与导出 Word / PDF 的页眉页脚、开头模板保持一致。
- 统计表新增「下载导入模板」按钮；自动保存状态提示更明确。
- 单文件 exe 解压目录使用 %LOCALAPPDATA%，并将 TEMP / TMP 切换到程序数据目录下的 tmp，兼容系统 TEMP 不可写的情况。
- 视频分析页面重排为左侧项目视频库 + 右侧分析区，支持多视频导入 / 拖拽并复制到项目文件夹 videos 子目录，分析结果保存到项目文件夹「视频分析」子目录。

### v3.1.0（2026-12-27）
- 视频分析新增《火灾视频分析报告》Word（.docx）/ PDF 导出：基本信息、监控时间校对、分析参数与统计、三时间告警表（北京时间 / 监控时间 / 秒数）、告警截图与结论说明。
- 监控时间校对与离线 OCR：填写北京时间与监控时间自动计算时间差；监控初始时间可手动填写或从视频 / 截图 / 画面识别；告警记录与报告按三时间显示。
- 项目视频重命名（同步迁移时间校对）、播放页内预览、分析按钮移到视频下方、告警截图点击查看大图、右侧「生成记录图片」网格 / 时间轴切换。
- 询问 / 勘验笔录支持「新窗口打开」独立编辑并自动同步；自定义问答输入时自动推荐匹配的常问问题；修复预览不固定问题。
- 视频分析增强：关注要素（火焰 / 烟雾 / 人员 / 汽车 / 电动车 / 自行车 / 公交车 / 货车）、重点区域画框、画面缩放平移与截图、分析倍速（极速 / 0.5×–4×）、多角度同步对比、自动裁黑边；默认模型切换为 fire_smoke_r3_e6_final_768_fp32.onnx（回退 fire_smoke_yolo26n_640.onnx），并内置人员 / 车辆检测模型 person_vehicle_yolo11s_640.onnx。

### v3.1.1（2026-12-27）
- 多角度同步对比优化：控制条紧凑排列、已选路数（最多 4 路）、每路按源视频原始宽高比显示不变形、后端同步取帧自动裁掉黑边、多路卡片等高对齐。
- 视频下方状态区域改为紧凑标签显示；结果目录单独一行并自动省略超长路径（悬停可看完整路径）。
- 修复右侧「生成记录图片」时间轴视图压缩：纵向时间线卡片固定缩略图尺寸 112×72，完整显示标题与北京时间 / 监控时间 / 秒数；网格模式文字省略保护。
- 项目视频行内直接重命名：双击文件名或点击「重命名」，回车 / 保存 / 失焦保存，Esc / 取消放弃。
- 新增「报告预览」弹窗：按 A4 报告版式预览完整内容，可点击截图查看大图，并可直接导出 Word / PDF。

## 验证与构建说明

- 各交付文件校验值见 checksums.txt；单文件 exe 已完成成品自检。
- 源码包包含完整 web 前端、Python 后端、GitHub Actions 构建流水线与 3 个内置 ONNX 模型，可按 README 在本地或 GitHub Actions 构建。

## 开源致谢与版权

- 本项目版权：© 2026 特控-刘灿。保留所有权利。
- 本产品由开源程序为基础，作者使用AI辅助设计编译完成。
- openPlan3D（MIT License，Copyright (c) 2026 theLodgeStudio，https://github.com/laanlabs/openPlan3D）：门窗开洞、2D 画布交互与 263 种组件库参考；合并版包含其 3D 运行时。许可证全文见 licenses/openPlan3D-MIT.txt 与 windows/版权与开源声明.txt。
- 其他开源组件：PyWebView（BSD-3-Clause）、Pillow（MIT-CMU）、openpyxl（MIT）、pystray（LGPL-3.0）、ONNX Runtime（MIT）、OpenCV（Apache-2.0）、NumPy（BSD-3-Clause）、RapidOCR / rapidocr_onnxruntime（Apache-2.0，依赖 pyclipper MIT、Shapely BSD-3-Clause、PyYAML MIT、six MIT、tqdm MIT / MPL-2.0）、Python（PSF License）、Microsoft Edge WebView2 Runtime。
- 视频分析模型：fire_smoke_r3_e6_final_768_fp32.onnx 取自 Supakorn289/fire-smoke-detection-r3e6 v1.0.0-r3e6（该仓库未声明整体许可；权重由 Ultralytics YOLOv8 训练，遵循 AGPL-3.0）；fire_smoke_yolo26n_640.onnx 取自 Ilker-Findik/FireDetection v0.2.0（仓库 MIT；权重由 Ultralytics 训练，遵循 AGPL-3.0）；person_vehicle_yolo11s_640.onnx 为 Ultralytics YOLO11s COCO 导出（AGPL-3.0）。模型文件按原样随程序内置，仅用于火焰 / 烟雾与人员车辆辅助识别，用户可自行替换为其它 ONNX 模型。
- 本软件为离线绘图、统计、时间线、笔录与视频分析辅助工具，默认不联网、不上传任何数据；视频检测结果仅作辅助参考，不能替代现场判断。询问 / 勘验笔录仅提供格式与本地导出，签名、捺印与日期由打印后手写。本软件为测试离线版，请注意信息保密。

---
如果需要源码或参与协作，请联系作者；本仓库不提供源代码。
