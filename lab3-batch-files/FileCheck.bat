@echo off
set /p FileName=Enter a file name:
if exist "%FileName%" (
 echo File exists.
) else (
 echo File does not exist.
)
