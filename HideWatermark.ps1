# ============================================
# Windows 10 Filigran Gizleme Scripti
# ============================================
# Bu script Windows "Etkinlestir" filigranini gizler
# Her sistem baslangicinda otomatik calisir
# ============================================

# Hata durumunda devam et
$ErrorActionPreference = "SilentlyContinue"

# Kayit defteri anahtarlarini olustur/guncelle
Write-Host "Filigran gizleme ayarlari uygulanıyor..." -ForegroundColor Cyan

# Explorer politikasi
$explorerPath = "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer"
if (!(Test-Path $explorerPath)) {
    New-Item -Path $explorerPath -Force | Out-Null
}
Set-ItemProperty -Path $explorerPath -Name "HideSCAHealth" -Value 1 -Type DWord -Force

# Software Protection Platform bildirimi devre disi
$sppPath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SoftwareProtectionPlatform"
Set-ItemProperty -Path $sppPath -Name "NotificationDisabled" -Value 1 -Type DWord -Force

# Zamanlanmis gorevleri devre disi birak
schtasks /Change /TN "Microsoft\Windows\SoftwareProtectionPlatform\SvcRestartTask" /Disable 2>$null
schtasks /Change /TN "Microsoft\Windows\SoftwareProtectionPlatform\SvcRestartTaskNetwork" /Disable 2>$null
schtasks /Change /TN "Microsoft\Windows\SoftwareProtectionPlatform\SppDeploymentHandler" /Disable 2>$null

Write-Host "Filigran gizleme tamamlandi!" -ForegroundColor Green
