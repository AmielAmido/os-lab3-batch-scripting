@echo off
echo Creating student folders...
for %%i in (Student1 Student2 Student3 Student4 Student5) do (
 mkdir %%i
 echo Folder created: %%i
)
echo.
echo All student folders were created.
