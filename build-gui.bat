@echo off
rem 一键重新编译（需要 VS2019/2022 构建工具；如路径不同请修改 MSBUILD）
set MSBUILD="C:\Program Files (x86)\Microsoft Visual Studio\2019\BuildTools\MSBuild\Current\Bin\MSBuild.exe"
%MSBUILD% repo\unlockfps-gui\unlockfps-gui.vcxproj /p:Configuration=Release /p:Platform=x64 /v:minimal /nologo
if %ERRORLEVEL%==0 copy /y repo\unlockfps-gui\x64\Release\unlockfps-gui.exe unlockfps-gui.exe
pause
