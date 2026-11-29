@echo off
REM Double-click to copy iPhone videos to Videos\iPhone Import over the USB cable.
REM Unlock the iPhone first and keep it unlocked while it copies.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\iphone_import.ps1" %*
pause
