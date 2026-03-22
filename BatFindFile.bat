::投置打印 Log的文术
set  filename="LIB_ALL_LOG.txt"
::设置不用拷贝的文本
set NoCopyFileName="ISNoCopyFiteName.txt"
echo ## 调用%~0 >>%filename%

::记录复制文件的数量
set /a IS_CopyNum=0
::记录未复制文件的数量
set /a IS_NoCopyNm=0


echo #源文件格式%~3 复制位置 %~dp0%~1 >>%filename% 
echo ##目标文件格式%~3 粘贴位置 %~dp0%~2 >>%filename% 
echo # >>%filename%

::设置文件人参位置
Set GeneratePath= "%~dp0%~1" 
Set DestnationPath= "%~dp0%~2"

echo #设置文件类型
echo #设置文件类型 >>%filename% 

set  DestExt=%~3

::@xcopy %GeneratePath%\1234.c  %DestnationPath%\  /y /i

IF NOT EXIST %~dp0%~1 (
echo #GeneratePath %~dp0%~1 is not find
echo #GeneratePath %%~dp0%~1 is not find >>%filename% 
GOTO end )

echo %DestExt%###############################################  >>%filename% 

@for /f "delims=" %%j in ('dir  /b/a-d/s  %~dp0%~1\%~3') do (

echo #待拷贝文件:%%~nxj >>%filename%

findstr /l "%%~nxj" %NoCopyFileName% 1>nul
 
if errorlevel 1 (
 echo #got one - %%~nxj not found
@xcopy %~dp0%~1\%%~nxj  %~dp0%~2\ /y /i
::echo errorlevelxcopy %errorlevel% 1 
::没找到一个不需要拷贝的文件
set /a IS_CopyNum+=1
) ELSE (
  echo got zero found %%~nxj
  echo #源路径找到不需要拷具的文件 %%~nxj >>%filename% 
::找到不需要拷贝的文件 
  set /a IS_NoCopyNum+=1
)
)

@echo #%DestExt%# IS_CopyNumis %IS_NoCopyNum% #%DestExt%# IS_NoCopyNum is %IS_NoCopyNum%
echo $$$$该路径拷贝%DestExt%数 %IS_NoCopyNum% 未拷贝 %DestExt%数 %IS_NoCopyNum% >>%filename% 
echo *>>%filename%
set /a IS_CopyNum=O 
set /a IS_NoCopyNum=O

echo #如有其他格式未拷贝请点击回车继续
pause

:end