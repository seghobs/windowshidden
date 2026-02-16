@echo off
:: ============================================
:: Windows 10 Filigran Gizleme - Kaldirma
:: ============================================

echo.
echo ============================================
echo  Windows 10 Filigran Gizleme Kaldirma
echo ============================================
echo.

echo [1/2] PowerShell scripti siliniyor...
del /F /Q "%USERPROFILE%\Documents\HideWatermark.ps1" 2>nul
echo       Tamamlandi!

echo [2/2] Baslangic scripti siliniyor...
del /F /Q "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\HideWatermark.bat" 2>nul
echo       Tamamlandi!

echo.
echo ============================================
echo  KALDIRMA TAMAMLANDI!
echo ============================================
echo.
echo Filigran gizleme araci kaldirildi.
echo Bilgisayarinizi yeniden baslattiktan sonra
echo filigran tekrar gorunecektir.
echo.

pause
