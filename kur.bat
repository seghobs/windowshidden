@echo off
:: Windows 10 Filigran Gizleme - Kurulum
:: Otomatik yonetici yetkisi alir

net session >nul 2>&1
if %errorLevel% neq 0 (
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

powershell -ExecutionPolicy Bypass -File "%~dp0KurulumMenu.ps1"
