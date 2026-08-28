@echo off
echo ======================================
echo   COMPUTER MAINTENANCE UTILITY
echo ======================================
echo.

REM 2. Ask for the student's name
set /p StudentName=Enter your name:

REM 3. Display the computer name
echo.
echo Computer Name: %computername%

REM 4. Display the current date and time
echo Date: %date%
echo Time: %time%

REM 5. Create a folder named MaintenanceReport
mkdir MaintenanceReport

REM 6-8. Create a text report, save student's name, save network info
echo COMPUTER MAINTENANCE REPORT > MaintenanceReport\Report.txt
echo ============================ >> MaintenanceReport\Report.txt
echo Student Name: %StudentName% >> MaintenanceReport\Report.txt
echo Computer Name: %computername% >> MaintenanceReport\Report.txt
echo Date: %date% >> MaintenanceReport\Report.txt
echo Time: %time% >> MaintenanceReport\Report.txt
echo. >> MaintenanceReport\Report.txt
echo --- Network Information --- >> MaintenanceReport\Report.txt
ipconfig >> MaintenanceReport\Report.txt

REM 9. Check whether a specific file exists
set /p CheckFile=Enter a file name to check:
if exist "%CheckFile%" (
 echo File check: %CheckFile% exists. >> MaintenanceReport\Report.txt
 echo File exists.
) else (
 echo File check: %CheckFile% does not exist. >> MaintenanceReport\Report.txt
 echo File does not exist.
)

REM 10. Completion message
echo.
echo Maintenance complete! Report saved in MaintenanceReport\Report.txt
echo.
type MaintenanceReport\Report.txt
