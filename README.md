# 特控火线辅助工具—离线版 · 编译产物发布

> © 2026 刘灿  
> 本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。  
> 版权声明：© 2026 特控-刘灿。保留所有权利。

当前版本：**v2.4.0**（Windows 10 / 11 64 位，完全离线运行，依赖系统 Microsoft Edge WebView2 Runtime）

本仓库仅公开发布编译后的可运行成果、使用说明与版权文档；源代码另行保存在私有仓库，不在本仓库公开。

## 下载内容

| 文件 | 说明 | 位置 |
| --- | --- | --- |
| `特控火线辅助工具—离线版.exe` | 精简版单文件（约 39.5 MB）：火灾图绘（平面图 / 方位图）、内置 3D 预览、火灾损失统计表，不依赖 openPlan3D 运行时 | 本仓库 `windows/` 目录 |
| `tekong-fireline-offline-win64-with-3d-v2.4.0.zip` | 含 openPlan3D 3D 户型运行时（约 122 MB），解压后保持 `openplan3d_runtime` 与 exe 同目录 | GitHub Releases `v2.4.0` 附件（单文件）；Gitee 发行版为 `.001 / .002` 两个分卷 + `merge-gitee-parts.bat` |
| `使用说明.txt` | 完整功能、快捷键与注意事项 | 本仓库 `windows/` 目录 |
| `版权与开源声明.txt` | 版权声明与第三方开源许可说明 | 本仓库 `windows/` 目录 |
| `checksums.txt` | 交付文件 SHA256 校验值 | 本仓库根目录 |

> **Gitee 发行版 3D 包说明**：Gitee 单个发行版附件上限为 100 MB，因此 122 MB 的含 3D 户型合并包在 Gitee 发行版拆分为两个 61 MB 分卷。请将 `tekong-fireline-offline-win64-with-3d-v2.4.0.zip.001`、`tekong-fireline-offline-win64-with-3d-v2.4.0.zip.002` 和 `merge-gitee-parts.bat` 下载到同一文件夹，双击 bat 合并为完整 zip 后再解压（合并后的 zip SHA256 为 `3FC76C73B8E2EE6A5417EBB5F0357CAD4E7DDCAFBE3D85E48CE8499191EAEBA0`）。GitHub Releases 中为可直接下载的完整单文件 zip。

**发行版页面**
- GitHub Releases：https://github.com/ichq1069/tekong-fireline-offline/releases/tag/v2.4.0
- Gitee 发行版：https://gitee.com/tz520/tekong-fireline-offline/releases/tag/v2.4.0

## 安装与使用

1. 下载 `特控火线辅助工具—离线版.exe` 后直接双击运行，无需安装、无需联网。
2. 使用含 3D 户型包时，请下载 `特控火线辅助工具—离线版-win64-含3D户型.zip` 并解压，保持 `openplan3d_runtime` 文件夹与 exe 位于同一目录。
3. 系统需为 Windows 10 / 11 64 位，并自带 Microsoft Edge WebView2 Runtime（Windows 11 通常已内置；Windows 10 若缺失请安装 WebView2 Runtime）。
4. 首次运行若提示“未知发布者”，选择“更多信息 → 仍要运行”。
5. 详细操作见 `windows/使用说明.txt`。

## v2.4.0 功能摘要

- **火灾项目首页**：先新建或打开火灾项目，再进入「火灾平面图 / 火灾方位图 / 火灾损失统计表」三部分。
- **火灾图绘**：墙体（默认墙厚 0.2 m、快捷值、双击结束）、门窗（19 种，点击或按 M 直接弹出二级菜单快速选型）、线段（五种线型）、组件库 263 种（填充颜色 / 图案、比例锁定、8 向手柄）、图层、黑白导出（起火点 / 过火区域可分别保留颜色）、多选批量操作与整体缩放、框选与套索、A3/A4 纸张自适应、无限画布、手绘草图离线转设计图、底图描图与标定。
- **内置 3D 预览**：由当前平面图 / 方位图离线生成可旋转的 3D 示意场景（墙体拉伸、门窗开洞、闭合区域 / 过火区域、组件体块、道路、起火点、底图），可调墙高与显示项并导出 3D PNG；不依赖 3D 户型模块。
- **火灾损失统计表**：左侧受损户列表（户号 / 户主 / 明细行数 / 折算金额 / 待补项），右侧在线填写或导入 Word 申报表 / Excel 明细表，内置建构筑物 31 项、设备 93 项物品名称，按 XF/T 185 自动计算成新率、折算方式与折算价格，并导出《财产损失明细表》Excel。
- **3D 户型（合并版）**：包含 openPlan3D 本地运行时，点击「3D户型」在本机随机端口启动并用默认浏览器打开，不联网。

## 验证与构建说明

- 本版本已通过开发版自检、单文件 exe 成品自检、3D 合并目录 exe 自检，以及 v2.0–v2.4 界面自动化回归测试。
- v2.4.0 单文件 exe 发布前已校验版本资源为 2.4.0.0、统计表导出正常、内置 3D 转换正常。
- 各交付文件校验值见 `checksums.txt`。

## 开源致谢与版权

- 本项目版权：© 2026 特控-刘灿。保留所有权利。
- 本产品由开源程序为基础，作者使用AI辅助设计编译完成。
- openPlan3D（MIT License，Copyright (c) 2026 theLodgeStudio，https://github.com/laanlabs/openPlan3D）：门窗开洞、2D 画布交互与 263 种组件库参考；合并版包含其 3D 运行时。许可证全文见 `licenses/openPlan3D-MIT.txt` 与 `windows/版权与开源声明.txt`。
- 其他开源组件：PyWebView（BSD-3-Clause）、Pillow（MIT-CMU）、openpyxl（MIT）、Python（PSF License）、Microsoft Edge WebView2 Runtime。
- 本软件为离线绘图与统计工具，不上传任何数据。

---
如果需要源码或参与协作，请联系作者；本仓库不提供源代码。
