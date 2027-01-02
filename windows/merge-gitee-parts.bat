@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
cd /d "%~dp0"
set "ZIP=tekong-fireline-offline-win64-with-3d-v3.3.9.zip"
set "EXE=tekong-fireline-offline-v3.3.9.exe"
set "OK=0"
if exist "%ZIP%.001" if exist "%ZIP%.002" if exist "%ZIP%.003" if exist "%ZIP%.004" (
  echo 正在合并 3D 户型合并包分卷...
  copy /b "%ZIP%.001"+"%ZIP%.002"+"%ZIP%.003"+"%ZIP%.004" "%ZIP%" >nul
  if exist "%ZIP%" (echo 已生成："%ZIP%"  & set "OK=1")
) else (
  if exist "%ZIP%.001" echo 未找到完整 3D 包分卷（需 .001 / .002 / .003 / .004 四个分卷），已跳过。
)
if exist "%EXE%.001" if exist "%EXE%.002" if exist "%EXE%.003" (
  echo 正在合并单文件 exe 分卷...
  copy /b "%EXE%.001"+"%EXE%.002"+"%EXE%.003" "%EXE%" >nul
  if exist "%EXE%" (echo 已生成："%EXE%"  & set "OK=1")
) else (
  if exist "%EXE%.001" echo 未找到完整 exe 分卷（需 .001 / .002 / .003 三个分卷），已跳过。
)
set "RT=recon3d-lightmesh-1.2.0.tkdep"
if exist "%RT%.001" if exist "%RT%.002" if exist "%RT%.003" (
  echo 正在合并 3D 重建运行时 1.2.0 分卷...
  copy /b "%RT%.001"+"%RT%.002"+"%RT%.003" "%RT%" >nul
  if exist "%RT%" (echo 已生成："%RT%"  & set "OK=1")
)
if "!OK!"=="1" (
  echo.
  echo 合并完成。含 3D 户型包请解压后保持 openplan3d_runtime 与 exe 在同一目录；单文件 exe 可直接运行。
) else (
  echo.
  echo 未找到可合并的分卷文件：请把 .001 / .002... 分卷与本脚本放在同一文件夹。
)
pause
