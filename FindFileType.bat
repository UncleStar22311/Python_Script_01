@echo off
::echo 8~0 本文件名
::echo 8~1 第一个参数源路径
::echo %~2 第二个参数目标路径
::echo 9~3 待拷贝文件格式
::设置打印 Log 的文本
set filename="LIB_ALL_LOG.txt"

echo ************************************** >>%filename%

echo ## 调用%~0 >>%filename%
echo ## 调用源路径%~1 >>%filename%
echo ## 调用目标路径%~2 >>%filename%
echo *>>%filename%
REM 调用的 BAT 文件   源路径  目标路径           文件类型 
call BatFindFile.bat  %~1     %~2\Source         *.c 
call BatFindFile.bat  %~1     %~2\include        *.h