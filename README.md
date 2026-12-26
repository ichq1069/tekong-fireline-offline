# 特控火线辅助工具—离线版 · 编译产物发布

> © 2026 刘灿  
> 本产品由开源程序为基础，作者刘灿使用AI辅助设计编译完成。  
> 版权声明：© 2026 特控-刘灿。保留所有权利。

当前版本：**v2.6.0**（Windows 10 / 11 64 位，完全离线运行，依赖系统 Microsoft Edge WebView2 Runtime）

本仓库仅公开发布编译后的可运行成果、使用说明与版权文档；源代码另行保存在私有仓库，不在本仓库公开。

## 下载内容

| 文件 | 说明 | 位置 |
| --- | --- | --- |
| `特控火线辅助工具—离线版.exe` | 精简版单文件（约 39.5 MB）：火灾图绘（平面图 / 方位图）、内置 3D 预览、火灾损失统计表，不依赖 openPlan3D 运行时 | 本仓库 `windows/` 目录 |
| `tekong-fireline-offline-win64-with-3d-v2.6.0.zip` | 含 openPlan3D 3D 户型运行时（约 122 MB），解压后保持 `openplan3d_runtime` 与 exe 同目录 | GitHub Releases `v2.6.0` 附件（单文件）；Gitee 发行版为 `.001 / .002` 两个分卷 + `merge-gitee-parts.bat` |
| `使用说明.txt` | 完整功能、快捷键与注意事项 | 本仓库 `windows/` 目录 |
| `版权与开源声明.txt` | 版权声明与第三方开源许可说明 | 本仓库 `windows/` 目录 |
| `checksums.txt` | 交付文件 SHA256 校验值 | 本仓库根目录 |

> **Gitee 发行版 3D 包说明**：Gitee 单个发行版附件上限为 100 MB，因此 122 MB 的含 3D 户型合并包在 Gitee 发行版拆分为两个 61 MB 分卷。请将 `tekong-fireline-offline-win64-with-3d-v2.6.0.zip.001`、`tekong-fireline-offline-win64-with-3d-v2.6.0.zip.002` 和 `merge-gitee-parts.bat` 下载到同一文件夹，双击 bat 合并为完整 zip 后再解压（合并后的 zip SHA256 为 `57B50CB269F0F9730C33C60D5DB5C42E43C5185BBC55D5081A6091D948AE02B2`）。GitHub Releases 中为可直接下载的完整单文件 zip。

**发行版页面**
- GitHub Releases：https://github.com/ichq1069/tekong-fireline-offline/releases/tag/v2.6.0
- Gitee 发行版：https://gitee.com/tz520/tekong-fireline-offline/releases/tag/v2.6.0

## 安装与使用

1. 下载 `特控火线辅助工具—离线版.exe` 后直接双击运行，无需安装、无需联网。
2. 使用含 3D 户型包时，请下载 `tekong-fireline-offline-win64-with-3d-v2.6.0.zip` 并解压，保持 `openplan3d_runtime` 文件夹与 exe 位于同一目录。
3. 系统需为 Windows 10 / 11 64 位，并自带 Microsoft Edge WebView2 Runtime（Windows 11 通常已内置；Windows 10 若缺失请安装 WebView2 Runtime）。
4. 首次运行若提示“未知发布者”，选择“更多信息 → 仍要运行”。
5. 详细操作见 `windows/使用说明.txt`。

## v2.6.0 更新摘要

- **后台托盘运行**：点击关闭按钮不再直接退出，程序隐藏到系统托盘继续后台运行；单击托盘图标恢复主窗口，右键托盘菜单选择「退出程序」彻底退出；首次最小化有气泡提示。
- **3D 预览门窗与物品细节**：门套、门扇嵌板、门缝、执手把手、防火门踢脚板、玻璃门拉手、推拉 / 折叠分扇、卷帘门叶片；窗框分格、窗台板、百叶与窗扇执手；衣柜、沙发、床、桌椅、冰箱、电视、洗衣机、厨房电器、树木、汽车、灭火器、马桶等体块细节；3D 拖动改用 rAF 节流。
- **统计折算修正**：柜式空调、冰柜按家电 10 年计算；消毒柜按厨房电器 8 年；已使用年限留空按“待补全”处理；设备重置估价优先作为重置价值基准；导入不再反推覆盖使用年限。
- **数据安全与导出**：统计表 Ctrl+Z 撤销 / Ctrl+Y 重做；关窗暂存草稿；恢复草稿后新建 / 打开项目先确认；暂存空间满提示；Excel 公式缓存读取；待补全导出确认；PNG 写入 300 DPI；PDF 标题随当前页标题；中文错误提示；项目另存路径白名单。
- 保留 v2.4.0 功能：火灾项目首页与三部分流程、左侧每户列表、门窗工具二级菜单、多选整体缩放、黑白导出、图层、线段、19 种门窗、263 种组件库等。

## 验证与构建说明

- 本版本已通过开发版自检、单文件 exe 成品自检、3D 合并目录 exe 自检、托盘后台自动化测试（关闭隐藏 / 显示 / 退出），以及 v2.0–v2.4 界面回归测试与 v2.5 专项测试（规则 / 撤销 / 导出确认 / 关窗暂存 / 草稿确认 / 公式单元格 / PNG DPI / 路径白名单 / 3D 细节）。
- v2.6.0 单文件 exe 发布前已校验版本资源为 2.6.0.0、pystray 托盘模块已打入、统计表导出正常、内置 3D 转换正常。
- 各交付文件校验值见 `checksums.txt`。

## 开源致谢与版权

- 本项目版权：© 2026 特控-刘灿。保留所有权利。
- 本产品由开源程序为基础，作者使用AI辅助设计编译完成。
- openPlan3D（MIT License，Copyright (c) 2026 theLodgeStudio，https://github.com/laanlabs/openPlan3D）：门窗开洞、2D 画布交互与 263 种组件库参考；合并版包含其 3D 运行时。许可证全文见 `licenses/openPlan3D-MIT.txt` 与 `windows/版权与开源声明.txt`。
- 其他开源组件：PyWebView（BSD-3-Clause）、Pillow（MIT-CMU）、openpyxl（MIT）、Python（PSF License）、Microsoft Edge WebView2 Runtime。
- 本软件为离线绘图与统计工具，不上传任何数据。

---
如果需要源码或参与协作，请联系作者；本仓库不提供源代码。
