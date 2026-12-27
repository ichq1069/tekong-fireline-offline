# 特控火线辅助工具—离线版 · 编译产物发布

> © 2026 刘灿  
> 本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。  
> 版权声明：© 2026 特控-刘灿。保留所有权利。

当前版本：**v2.9.0**（Windows 10 / 11 64 位，完全离线运行，依赖系统 Microsoft Edge WebView2 Runtime）

本仓库仅公开发布编译后的可运行成果、使用说明与版权文档；源代码另行保存在私有仓库，不在本仓库公开。

## 下载内容

| 文件 | 说明 | 位置 |
| --- | --- | --- |
| `tekong-fireline-offline-v2.9.0.exe` | 精简版单文件（约 110.4 MB）：平面图 / 方位图、火灾时间线、询问笔录 / 勘验笔录、内置 3D 预览、火灾损失统计表、视频分析（ONNX 模型已内置）、后台托盘，不依赖 openPlan3D 运行时 | GitHub Releases `v2.9.0` 附件（因 exe 超过 GitHub 100 MB 仓库文件上限，不放入仓库）；Gitee 发行版为 `.001 / .002` 两个分卷 + `merge-gitee-parts.bat` |
| `tekong-fireline-offline-win64-with-3d-v2.9.0.zip` | 含 openPlan3D 3D 户型运行时（约 189.0 MB），解压后保持 `openplan3d_runtime` 与 exe 同目录 | GitHub Releases `v2.9.0` 附件（单文件）；Gitee 发行版为 `.001 / .002 / .003` 三个分卷 + `merge-gitee-parts.bat` |
| `tekong-fireline-offline-manual-v2.9.0.txt` | 完整功能、快捷键与注意事项 | Release 附件；本仓库 `windows/使用说明.txt` |
| `tekong-fireline-offline-copyright-v2.9.0.txt` | 版权声明与第三方开源许可说明（含 ONNX 模型许可披露） | Release 附件；本仓库 `windows/版权与开源声明.txt` |
| `tekong-fireline-offline-src-v2.9.0.zip` | 源码包（含 GitHub Actions 流水线、内置模型） | Release 附件 |
| `checksums.txt` | 交付文件 SHA256 校验值 | 本仓库根目录 |

> **Gitee 发行版分卷说明**：Gitee 单个发行版附件上限为 100 MB，因此单文件 exe 拆分为 2 个分卷（约 55.2 MB / 个），含 3D 户型合并包拆分为 3 个分卷（约 63.0 MB / 个）。请将所需文件的分卷与 `merge-gitee-parts.bat` 下载到同一文件夹，双击 bat 合并为完整文件后再使用（合并后的 SHA256 见 `checksums.txt`）。GitHub Releases 中为可直接下载的完整单文件。

**发行版页面**
- GitHub Releases：https://github.com/ichq1069/tekong-fireline-offline/releases/tag/v2.9.0
- Gitee 发行版：https://gitee.com/tz520/tekong-fireline-offline/releases/tag/v2.9.0

## 安装与使用

1. 下载单文件 exe 后直接双击运行，无需安装、无需联网。
2. 使用含 3D 户型包时，请下载合并 zip 并解压，保持 `openplan3d_runtime` 文件夹与 exe 位于同一目录。
3. 系统需为 Windows 10 / 11 64 位，并自带 Microsoft Edge WebView2 Runtime（Windows 11 通常已内置；Windows 10 若缺失请安装 WebView2 Runtime）。
4. 首次运行若提示“未知发布者”，选择“更多信息 → 仍要运行”。
5. 启动时先显示加载页，随后弹出欢迎页提示「本软件为测试离线版，请注意信息保密。」；点击「进入火灾项目首页」继续。
6. 详细操作见 `windows/使用说明.txt`。

## v2.9.0 更新摘要

- **新增「询问笔录」制作页**：参照消防救援机构《询问笔录》样例版式（A4、仿宋_GB2312、标题 22pt、正文 15pt、固定行距 590、字段与问答下划线、页眉「第 X 次」与页脚「第 X 页 共 Y 页」自动域）。填写时间、地点、被询问人信息（输入 18 位身份证号自动识别出生日期与性别）、案由；标准告知（出示执法证件、权利义务、回避）与结尾问句自动生成，可逐条添加自定义问答；可导出 Word（.docx）与 PDF（A4）。
- **新增「勘验笔录」制作页**：参照《火灾现场勘验笔录》样例版式（标题「火灾现场勘验笔录」18pt、正文 14pt、页眉「第 X 次勘验」与「第 X 页共 Y 页」自动域）；填写勘验时间、地点、勘验人员（姓名 / 单位 / 职务，可多名）、气象条件、勘验情况开头综述及（一）环境勘验、（二）初步勘验、（三）细项勘验、（四）专项勘验；提供「插入开头模板」；文末含勘验负责人 / 记录人 / 勘验人（签名）与证人或当事人（签名）、日期、身份证件号码、单位或住址栏；可导出 Word 与 PDF。
- **单位名称自动生成**：两页均只需填写单位简称（如「玄武区」）并选择后缀（默认「消防救援局」），自动生成单位全称「玄武区消防救援局」，并自动用于询问人 / 记录人工作单位、询问开头、勘验人员默认单位与开头模板。
- **多份笔录管理**：每个项目可保存多份询问笔录 / 勘验笔录（下拉切换、新建、复制、删除），随项目 `.fsp` 与项目文件夹保存；首页项目卡片新增「询问笔录」「勘验笔录」磁贴并显示份数；顶部标签调整为「平面图」「方位图」「时间线」「询问笔录」「勘验笔录」「视频分析」「火灾损失统计表」。
- 保留 v2.8.1 统计上报金额与折算后金额汇总、时间线去年级 / 到秒 / 毫秒精度，以及 v2.8.0 火灾时间线、方位图专用工具栏与 21 种方位图组件、启动欢迎页、v2.7.0 视频分析、v2.6.0 后台托盘、v2.5.0 3D 预览细节与统计折算修正等全部功能。

## 验证与构建说明

- 本版本已通过开发版功能测试（询问 / 勘验笔录页面、单位全称自动联动、身份证号识别、问答 / 人员增删、Word 与 PDF 导出、项目保存往返、自检），单文件 exe 成品自检（版本资源 2.9.0.0；统计 / 3D / UI / JSON / 时间线 / 笔录子项全部通过；打包后询问笔录与勘验笔录的 Word / PDF 导出成功；ONNX 推理探测通过）以及 3D 合并版 exe 自检（openplan3d 可用、笔录与时间线导出成功）。
- 各交付文件校验值见 `checksums.txt`。

## 开源致谢与版权

- 本项目版权：© 2026 特控-刘灿。保留所有权利。
- 本产品由开源程序为基础，作者使用AI辅助设计编译完成。
- openPlan3D（MIT License，Copyright (c) 2026 theLodgeStudio，https://github.com/laanlabs/openPlan3D）：门窗开洞、2D 画布交互与 263 种组件库参考；合并版包含其 3D 运行时。许可证全文见 `licenses/openPlan3D-MIT.txt` 与 `windows/版权与开源声明.txt`。
- 其他开源组件：PyWebView（BSD-3-Clause）、Pillow（MIT-CMU）、openpyxl（MIT）、pystray（LGPL-3.0）、ONNX Runtime（MIT）、OpenCV（Apache-2.0）、NumPy（BSD-3-Clause）、Python（PSF License）、Microsoft Edge WebView2 Runtime。
- 视频分析默认模型：Ilker-Findik/FireDetection v0.2.0（仓库 MIT 许可；权重由 Ultralytics 训练，相关权重遵循 AGPL-3.0）。
- 本软件为离线绘图、统计、时间线、笔录与视频分析辅助工具，不上传任何数据；视频检测结果仅作辅助参考，不能替代现场判断。询问 / 勘验笔录仅提供格式与本地导出，签名、捺印与日期由打印后手写。本软件为测试离线版，请注意信息保密。

---
如果需要源码或参与协作，请联系作者；本仓库不提供源代码。
