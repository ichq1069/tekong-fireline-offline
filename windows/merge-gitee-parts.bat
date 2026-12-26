@echo off
setlocal
cd /d "%~dp0"
echo 正在合并 3D 户型合并包分卷...
copy /b "tekong-fireline-offline-win64-with-3d-v2.6.0.zip.001"+"tekong-fireline-offline-win64-with-3d-v2.6.0.zip.002" "tekong-fireline-offline-win64-with-3d-v2.6.0.zip" >nul
if %errorlevel%==0 (
  echo 合并完成：tekong-fireline-offline-win64-with-3d-v2.6.0.zip
  echo 请解压该 zip，并保持 openplan3d_runtime 与 exe 在同一目录。
) else (
  echo 合并失败：请确认两个分卷 .001 / .002 与脚本位于同一目录。
)
pause
