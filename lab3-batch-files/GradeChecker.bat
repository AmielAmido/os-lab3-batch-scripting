@echo off
set /p Grade=Enter your grade:
if %Grade% GEQ 75 (
 echo Congratulations! You passed.
) else (
 echo You did not pass.
)
