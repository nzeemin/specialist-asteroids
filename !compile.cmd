@echo off
if exist aster0.bin del aster0.bin
if exist aster0.inc del aster0.inc
if exist aster0.lst del aster0.lst
if exist aster1.bin del aster1.bin
if exist aster1.lst del aster1.lst
if exist aster1.zx0 del aster1.zx0
if exist asteroids.bin del asteroids.bin
if exist asteroids.rks del asteroids.rks

rem Define ESCchar to use in ANSI escape sequences
rem https://stackoverflow.com/questions/2048509/how-to-echo-with-different-colors-in-the-windows-command-line
for /F "delims=#" %%E in ('"prompt #$E# & for %%E in (1) do rem"') do set "ESCchar=%%E"

for /f "tokens=2 delims==" %%a in ('wmic OS Get localdatetime /value') do set "dt=%%a"
set "YY=%dt:~2,2%" & set "YYYY=%dt:~0,4%" & set "MM=%dt:~4,2%" & set "DD=%dt:~6,2%"
set "DATESTAMP=%YYYY%-%MM%-%DD%"
for /f %%i in ('git rev-list HEAD --count') do (set REVISION=%%i)
echo VER.%REVISION% %DATESTAMP%
echo 	DEFM "VER.%REVISION% %DATESTAMP%" > version.inc

echo Compiling aster0 first pass...
tools\sjasmplus --nologo --msg=war --i8080 aster0.asm --lst=aster0.lst --exp=aster0.inc -DLZSIZE1=19000 --raw=aster0.bin
if errorlevel 1 goto Failed
dir /-c aster0.bin|findstr /R /C:"aster0.bin"

echo Compiling code...
tools\sjasmplus --nologo --msg=war --i8080 aster1.asm --lst=aster1.lst --raw=aster1.bin
if errorlevel 1 goto Failed
dir /-c aster1.bin|findstr /R /C:"aster1.bin"

echo Compressing ...
tools\salvador.exe -classic -c aster1.bin aster1.zx0
if errorlevel 1 goto Failed
dir /-c aster1.zx0|findstr /R /C:"aster1.zx0"

echo Compiling aster0 second pass...
call :FileSize aster1.zx0
set lzsize1=%fsize%
tools\sjasmplus --nologo --msg=war --i8080 aster0.asm --lst=aster0.lst --exp=aster0.inc -DLZSIZE1=%lzsize1% --raw=aster0.bin
if errorlevel 1 goto Failed

copy /b aster0.bin+aster1.zx0 asteroids.bin >nul

echo Converting asteroids.bin to rks...
python .\tools\bin2rks.py asteroids.bin
dir /-c asteroids.rks|findstr /R /C:"asteroids.rks"

echo %ESCchar%[92mSUCCESS%ESCchar%[0m
exit

:Failed
@echo off
echo %ESCchar%[91mFAILED%ESCchar%[0m
exit /b

:FileSize
set fsize=%~z1
exit /b 0
