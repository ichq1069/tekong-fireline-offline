# 特控火线辅助工具—离线版 · 编译产物发布

> © 2026 刘灿  
> 本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。  
> 版权声明：© 2026 特控-刘灿。保留所有权利。

当前版本：**v2.8.1**（Windows 10 / 11 64 位，完全离线运行，依赖系统 Microsoft Edge WebView2 Runtime）

本仓库仅公开发布编译后的可运行成果、使用说明与版权文档；源代码另行保存在私有仓库，不在本仓库公开。

## 下载内容

| 文件 | 说明 | 位置 |
| --- | --- | --- |
| \`tekong-fireline-offline-v2.8.1.exe\` | 精简版单文件（约 110.3 MB）：平面图 / 方位图、火灾时间线、内置 3D 预览、火灾损失统计表、视频分析（ONNX 模型已内置）、后台托盘，不依赖 openPlan3D 运行时 | GitHub Releases \`v2.8.1\` 附件（因 exe 超过 GitHub 100 MB 仓库文件上限，不放入仓库）；Gitee 发行版为 \`.001 / .002\` 两个分卷 + \`merge-gitee-parts.bat\` |
| \`tekong-fireline-offline-win64-with-3d-v2.8.1.zip\` | 含 openPlan3D 3D 户型运行时（约 188.9 MB），解压后保持 \`openplan3d_runtime\` 与 exe 同目录 | GitHub Releases \`v2.8.1\` 附件（单文件）；Gitee 发行版为 \`.001 / .002 / .003\` 三个分卷 + \`merge-gitee-parts.bat\` |
| \`tekong-fireline-offline-manual-v2.8.1.txt\` | 完整功能、快捷键与注意事项 | Release 附件；本仓库 \`windows/使用说明.txt\` |
| \`tekong-fireline-offline-copyright-v2.8.1.txt\` | 版权声明与第三方开源许可说明（含 ONNX 模型许可披露） | Release 附件；本仓库 \`windows/版权与开源声明.txt\` |
| \`tekong-fireline-offline-src-v2.8.1.zip\` | 源码包（含 GitHub Actions 流水线、内置模型） | Release 附件 |
| \`checksums.txt\` | 交付文件 SHA256 校验值 | 本仓库根目录 |

> **Gitee 发行版分卷说明**：Gitee 单个发行版附件上限为 100 MB，因此单文件 exe 拆分为 2 个分卷（约 55.2 MB / 个），含 3D 户型合并包拆分为 3 个分卷（约 63.0 MB / 个）。请将所需文件的分卷与 \`merge-gitee-parts.bat\` 下载到同一文件夹，双击 bat 合并为完整文件后再使用（合并后的 SHA256 见 \`checksums.txt\`）。GitHub Releases 中为可直接下载的完整单文件。

**发行版页面**
- GitHub Releases：https://github.com/ichq1069/tekong-fireline-offline/releases/tag/v2.8.1
- Gitee 发行版：https://gitee.com/tz520/tekong-fireline-offline/releases/tag/v2.8.1

## 安装与使用

1. 下载单文件 exe 后直接双击运行，无需安装、无需联网。
2. 使用含 3D 户型包时，请下载合并 zip 并解压，保持 \`openplan3d_runtime\` 文件夹与 exe 位于同一目录。
3. 系统需为 Windows 10 / 11 64 位，并自带 Microsoft Edge WebView2 Runtime（Windows 11 通常已内置；Windows 10 若缺失请安装 WebView2 Runtime）。
4. 首次运行若提示“未知发布者”，选择“更多信息 → 仍要运行”。
5. 启动时先显示加载页，随后弹出欢迎页提示「本软件为测试离线版，请注意信息保密。」；点击「进入火灾项目首页」继续。
6. 详细操作见 \`windows/使用说明.txt\`。

## v2.8.1 更新摘要

- **统计上报金额与折算后金额（v2.8.1）**：统计表顶部摘要分别显示建构筑物及装修、设备及其他财产、合计的「上报金额」与「折算后金额」；导出 Excel「折算说明」新增「上报金额合计(建构筑物及装修)」「上报金额合计(设备及其他财产)」「上报金额合计」，「按户汇总」新增「上报合计」列。
- **时间线精度升级（v2.8.1）**：时间去除年份，精确到秒并支持毫秒（未填秒/毫秒默认 00/000），格式 MM-DD HH:mm:ss.SSS；PNG/PDF/Word/Excel 导出同步。
- **火灾时间线汇总（v2.8.0 新增）**：项目顶部「时间线」记录时间、内容与数据来源，修改时间后自动按时间先后排序；可导出 PNG 图片（多页合并长图）、多页 PDF、Word（.docx）与 Excel（.xlsx），均带项目名称、导出时间与版权页脚；首页项目卡片新增「火灾时间线」磁贴。
- **模块标签调整**：进入项目后顶部标签为「平面图」「方位图」「时间线」「视频分析」「火灾损失统计表」。
- **方位图专用工具栏与组件库**：切到方位图自动隐藏墙体、门窗、草图等室内工具，组件库切换为 21 种方位图组件（住宅小区、小区楼栋、单位 / 机关、学校、医院、商场 / 超市、宾馆 / 酒店、加油站、工厂 / 企业、沿街商铺、小区大门、停车场、道路、消防通道、小区 / 单位 / 道路名称牌、名称标注牌、消火栓、消防水源、围墙），隐藏室内门窗家具组件；方位图新页面默认比例 1:500；组件名称 / 标注可在右侧修改。
- **左上角名称修复**：窗口标题统一为「特控火线辅助工具—离线版」，应用内顶栏仅保留火焰标识，不再重复显示软件名称与旧副标题。
- **启动加载页与欢迎页**：启动显示火焰图标与进度条加载页，随后弹出欢迎页提示「本软件为测试离线版，请注意信息保密。」。
- 保留 v2.7.0 视频分析（ONNX 火焰 / 烟雾检测、TPT / AVT 时序确认、托盘后台告警）、v2.6.0 后台托盘、v2.5.0 3D 预览细节与统计折算修正、v2.0–v2.4 全部功能。

## 验证与构建说明

- 本版本已通过开发版自检、单文件 exe 成品自检（版本资源 2.8.0.0；统计 / 3D / 时间线 / JSON / UI 子项全部通过；打包后时间线 PNG / PDF / Word / Excel 四种导出成功；ONNX 推理探测通过）、v2.8.1 功能端到端测试（启动加载页与欢迎页、五个模块标签、方位图工具栏与 21 种组件、组件名称标注编辑、时间线新增 / 自动排序 / 导出），以及托盘后台与视频分析后端回归测试。
- 各交付文件校验值见 \`checksums.txt\`。

## 开源致谢与版权

- 本项目版权：© 2026 特控-刘灿。保留所有权利。
- 本产品由开源程序为基础，作者使用AI辅助设计编译完成。
- openPlan3D（MIT License，Copyright (c) 2026 theLodgeStudio，https://github.com/laanlabs/openPlan3D）：门窗开洞、2D 画布交互与 263 种组件库参考；合并版包含其 3D 运行时。许可证全文见 \`licenses/openPlan3D-MIT.txt\` 与 \`windows/版权与开源声明.txt\`。
- 其他开源组件：PyWebView（BSD-3-Clause）、Pillow（MIT-CMU）、openpyxl（MIT）、pystray（LGPL-3.0）、ONNX Runtime（MIT）、OpenCV（Apache-2.0）、NumPy（BSD-3-Clause）、Python（PSF License）、Microsoft Edge WebView2 Runtime。
- 视频分析默认模型：Ilker-Findik/FireDetection v0.2.0（仓库 MIT 许可；权重由 Ultralytics 训练，相关权重遵循 AGPL-3.0）。
- 本软件为离线绘图、统计、时间线与视频分析辅助工具，不上传任何数据；视频检测结果仅作辅助参考，不能替代现场判断。本软件为测试离线版，请注意信息保密。

---
如果需要源码或参与协作，请联系作者；本仓库不提供源代码。
