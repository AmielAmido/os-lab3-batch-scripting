@echo off
echo Gathering system information...
mkdir SystemReport
systeminfo > SystemReport\SystemInfo.txt
hostname >> SystemReport\SystemInfo.txt
ipconfig >> SystemReport\SystemInfo.txt
echo.
echo System report successfully created!
dir SystemReport
type SystemReport\SystemInfo.txt
