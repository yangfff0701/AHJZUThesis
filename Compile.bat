@echo off
chcp 65001 >nul

set THESIS=main
set flag=%1
if "%flag%"=="" set flag=thesis

if "%flag%"=="thesis"   goto thesis
if "%flag%"=="clean"    goto clean
if "%flag%"=="cleanall" goto cleanall
if "%flag%"=="wordcount" goto wordcount
goto help

:thesis
echo Compile . . .
latexmk -quiet -file-line-error -halt-on-error -interaction=nonstopmode %THESIS%
goto eof

:clean
echo Clean files . . .
latexmk -quiet -c %THESIS%
goto eof

:cleanall
echo Clean files . . .
latexmk -quiet -C %THESIS%
goto eof

:wordcount
texcount %THESIS%.tex -inc -chinese
goto eof

:help
echo Usage: Compile.bat [thesis^|clean^|cleanall^|wordcount]
goto eof

:eof
