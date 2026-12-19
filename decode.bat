@echo off
setlocal enabledelayedexpansion

REM Loop from 1 to 32
for /L %%i in (1,1,32) do (
    REM Pad the number with leading zeros to 3 digits (for the output extension)
    set "num=00%%i"
    set "num=!num:~-3!"

    set "infile=%%i.txt"
    set "outfile=python-3.14.11-amd64.exe.!num!"

    if exist "!infile!" (
        echo Decoding !infile! -^> !outfile! ...
        certutil -decode "!infile!" "!outfile!"
    ) else (
        echo [SKIP] !infile! not found
    )
)

echo.
echo Done! All 32 files decoded.
pause
