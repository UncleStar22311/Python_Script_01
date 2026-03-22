@echo off
::echo %~1 第一个参数源路拦
::echo %~2 第二个参数目标路经 
::echo %~3 拷持文件格式
echo ####本文路径%~0 
echo ###当前路经:%~dp0
echo ####当前时间 %date:~0,4%/%date:~5,2%/%date:~8,2%  %time:~0,2%:%time:~3,2%:%time:~6,2%

if not exist %~dp0\LIB_All_LOG.txt ( 
echo ##此路径不存在 LIB_All_LOG.txt 
GOTO CreateLIB_AIL_LOG)

echo ##删除旧的 LIB_ALL_LOG.txt 文本	

del %~dp0\LIB_ALL_LOG.txt /f/s/q/a

:CreateLIB_AIL_LOG

cd .> LIB_ALL_LOG.txt

echo ##新建 LIB_ALL_LOG.txt 完成

set  filename="LIB_ALL_LOG.txt"

echo ####当前生成时间##### %date:~0,4%/%date:~5,2%/%date:~8,2%  %time:~0,2%:%time:~3,2%:%time:~6,2% > LIB_ALL_LOG.txt
echo ####当前生成时间##### %date:~0,4%/%date:~5,2%/%date:~8,2%  %time:~0,2%:%time:~3,2%:%time:~6,2%
echo ##:PROGBCT: Sample >>LIB_ALL_LOG.txt 
echo ## AUTHOR: 星叔 >>LIB_ALL_LOG.txt 
echo #调用%~0 >>%filename%

pause

if not exist %~dp0\SourceMirror (
echo ##当前路径无 SourceMirror >>"%filename%"
echo ##当前路径无 SourceMirror 
GOTO CreateFolder)

echo #删除旧的 SourceMirror 文件夹 
echo #删除旧的 SourceMirror 文件夹 >>"%filename%"
rd /s /q %~dp0\SourceMirror
:CreateFolder

echo ##创建新的 APP 当前路径
md %~dp0\SourceMirror\include 
md %~dp0\SourceMirror\Source
echo * >>%filename%
echo * >>%filename%

::调用的  BAT 文件    源路样      目标路径 
echo ######### App ###########开始调用############## >>%filename%
call FindFileType.bat Appcfg  SourceMirror 

echo ##### PROGECT ###### 调用完成 ###### >>%filename%

echo   ##脚本调用完成，回车退出##
pause