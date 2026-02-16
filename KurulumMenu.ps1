# ============================================
# Windows 10 Filigran Gizleme - Kurulum Menu
# ============================================

$Host.UI.RawUI.WindowTitle = 'Filigran Gizleme Kurulumu'
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

function Write-Color($text, $color) { 
    Write-Host $text -ForegroundColor $color -NoNewline 
}

function Write-ColorLine($text, $color) { 
    Write-Host $text -ForegroundColor $color 
}

function Write-Banner {
    Clear-Host
    Write-Host ''
    Write-ColorLine '  +-----------------------------------------------------------+' Cyan
    Write-ColorLine '  |                                                           |' Cyan
    Write-Color     '  |  ' Cyan; Write-Color '     FILIGRAN GIZLEME ARACI     ' Yellow; Write-ColorLine '                   |' Cyan
    Write-ColorLine '  |                                                           |' Cyan
    Write-Color     '  |           ' Cyan; Write-Color 'Windows 10 Watermark Remover' White; Write-ColorLine '                |' Cyan
    Write-Color     '  |                    ' Cyan; Write-Color 'v1.0.0' DarkGray; Write-ColorLine '                             |' Cyan
    Write-ColorLine '  |                                                           |' Cyan
    Write-ColorLine '  +-----------------------------------------------------------+' Cyan
    Write-Host ''
}

function Show-Menu {
    Write-ColorLine '  +-----------------------------------------------------------+' DarkCyan
    Write-Color     '  |  ' DarkCyan; Write-Color '[1]' Green; Write-Color ' KUR    ' White; Write-Color '- Filigran gizlemeyi kur ve etkinlestir' Gray; Write-ColorLine '  |' DarkCyan
    Write-Color     '  |  ' DarkCyan; Write-Color '[2]' Yellow; Write-Color ' KALDIR ' White; Write-Color '- Filigran gizlemeyi kaldir            ' Gray; Write-ColorLine '  |' DarkCyan
    Write-Color     '  |  ' DarkCyan; Write-Color '[3]' Magenta; Write-Color ' ONAR   ' White; Write-Color '- Ayarlari yeniden uygula              ' Gray; Write-ColorLine '  |' DarkCyan
    Write-Color     '  |  ' DarkCyan; Write-Color '[0]' Red; Write-Color ' CIKIS  ' White; Write-Color '- Programdan cik                        ' Gray; Write-ColorLine '  |' DarkCyan
    Write-ColorLine '  +-----------------------------------------------------------+' DarkCyan
    Write-Host ''
}

function Show-Progress($step, $total, $text) {
    $percent = [math]::Round(($step / $total) * 100)
    $filled = [math]::Round($percent / 5)
    $empty = 20 - $filled
    $bar = ('=' * $filled) + ('-' * $empty)
    Write-Host "`r  [$bar] $percent% - $text                    " -NoNewline -ForegroundColor Green
}

function Install-Watermark {
    Write-Host ''
    Write-ColorLine '  >>> Kurulum baslatiliyor...' Yellow
    Write-Host ''
    Start-Sleep -Milliseconds 500
    
    Show-Progress 1 4 'Script kopyalaniyor'
    Copy-Item "$scriptDir\HideWatermark.ps1" "$env:USERPROFILE\Documents\HideWatermark.ps1" -Force
    Start-Sleep -Milliseconds 800
    
    Show-Progress 2 4 'Baslangic ayarlaniyor'
    Copy-Item "$scriptDir\HideWatermark.bat" "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup\HideWatermark.bat" -Force
    Start-Sleep -Milliseconds 800
    
    Show-Progress 3 4 'Kayit defteri guncelleniyor'
    $explorerPath = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'
    if (!(Test-Path $explorerPath)) { New-Item -Path $explorerPath -Force | Out-Null }
    Set-ItemProperty -Path $explorerPath -Name 'HideSCAHealth' -Value 1 -Type DWord -Force -ErrorAction SilentlyContinue
    Set-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SoftwareProtectionPlatform' -Name 'NotificationDisabled' -Value 1 -Type DWord -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 800
    
    Show-Progress 4 4 'Gorevler devre disi birakiliyor'
    schtasks /Change /TN 'Microsoft\Windows\SoftwareProtectionPlatform\SvcRestartTask' /Disable 2>$null
    schtasks /Change /TN 'Microsoft\Windows\SoftwareProtectionPlatform\SvcRestartTaskNetwork' /Disable 2>$null
    Start-Sleep -Milliseconds 500
    
    Write-Host ''
    Write-Host ''
    Write-ColorLine '  +-----------------------------------------------------------+' Green
    Write-Color     '  |  ' Green; Write-Color '[OK] KURULUM BASARIYLA TAMAMLANDI!' White; Write-ColorLine '                    |' Green
    Write-ColorLine '  +-----------------------------------------------------------+' Green
    Write-Color     '  |  ' Green; Write-Color 'Filigran her sistem baslangicinda otomatik' Gray; Write-ColorLine '              |' Green
    Write-Color     '  |  ' Green; Write-Color 'olarak gizlenecektir.' Gray; Write-ColorLine '                                    |' Green
    Write-ColorLine '  |                                                           |' Green
    Write-Color     '  |  ' Green; Write-Color '[!] Bilgisayari yeniden baslatmaniz onerilir.' Yellow; Write-ColorLine '        |' Green
    Write-ColorLine '  +-----------------------------------------------------------+' Green
}

function Uninstall-Watermark {
    Write-Host ''
    Write-ColorLine '  >>> Kaldirma baslatiliyor...' Yellow
    Write-Host ''
    Start-Sleep -Milliseconds 500
    
    Show-Progress 1 2 'Script siliniyor'
    Remove-Item "$env:USERPROFILE\Documents\HideWatermark.ps1" -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 800
    
    Show-Progress 2 2 'Baslangic scripti siliniyor'
    Remove-Item "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup\HideWatermark.bat" -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 800
    
    Write-Host ''
    Write-Host ''
    Write-ColorLine '  +-----------------------------------------------------------+' Yellow
    Write-Color     '  |  ' Yellow; Write-Color '[OK] KALDIRMA TAMAMLANDI!' White; Write-ColorLine '                            |' Yellow
    Write-ColorLine '  +-----------------------------------------------------------+' Yellow
    Write-Color     '  |  ' Yellow; Write-Color 'Bilgisayari yeniden baslattiktan sonra' Gray; Write-ColorLine '                 |' Yellow
    Write-Color     '  |  ' Yellow; Write-Color 'filigran tekrar gorunecektir.' Gray; Write-ColorLine '                          |' Yellow
    Write-ColorLine '  +-----------------------------------------------------------+' Yellow
}

function Repair-Watermark {
    Write-Host ''
    Write-ColorLine '  >>> Onarim baslatiliyor...' Magenta
    Write-Host ''
    Start-Sleep -Milliseconds 500
    
    Show-Progress 1 2 'Kayit defteri onariliyor'
    $explorerPath = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'
    if (!(Test-Path $explorerPath)) { New-Item -Path $explorerPath -Force | Out-Null }
    Set-ItemProperty -Path $explorerPath -Name 'HideSCAHealth' -Value 1 -Type DWord -Force -ErrorAction SilentlyContinue
    Set-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SoftwareProtectionPlatform' -Name 'NotificationDisabled' -Value 1 -Type DWord -Force -ErrorAction SilentlyContinue
    Start-Sleep -Milliseconds 800
    
    Show-Progress 2 2 'Gorevler devre disi birakiliyor'
    schtasks /Change /TN 'Microsoft\Windows\SoftwareProtectionPlatform\SvcRestartTask' /Disable 2>$null
    schtasks /Change /TN 'Microsoft\Windows\SoftwareProtectionPlatform\SvcRestartTaskNetwork' /Disable 2>$null
    Start-Sleep -Milliseconds 500
    
    Write-Host ''
    Write-Host ''
    Write-ColorLine '  +-----------------------------------------------------------+' Magenta
    Write-Color     '  |  ' Magenta; Write-Color '[OK] ONARIM TAMAMLANDI!' White; Write-ColorLine '                              |' Magenta
    Write-ColorLine '  +-----------------------------------------------------------+' Magenta
    Write-Color     '  |  ' Magenta; Write-Color 'Ayarlar yeniden uygulandi.' Gray; Write-ColorLine '                            |' Magenta
    Write-Color     '  |  ' Magenta; Write-Color 'Bilgisayari yeniden baslatin.' Gray; Write-ColorLine '                          |' Magenta
    Write-ColorLine '  +-----------------------------------------------------------+' Magenta
}

# Ana dongu
do {
    Write-Banner
    Show-Menu
    Write-Color '  Seciminiz [0-3]: ' White
    $choice = Read-Host
    
    switch ($choice) {
        '1' { 
            Install-Watermark
            Write-Host ''
            Write-Color '  Devam etmek icin bir tusa basin...' DarkGray
            $null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')
        }
        '2' { 
            Uninstall-Watermark
            Write-Host ''
            Write-Color '  Devam etmek icin bir tusa basin...' DarkGray
            $null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')
        }
        '3' { 
            Repair-Watermark
            Write-Host ''
            Write-Color '  Devam etmek icin bir tusa basin...' DarkGray
            $null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')
        }
        '0' { 
            Write-Host ''
            Write-ColorLine '  Gorusuruz!' Cyan
            Start-Sleep -Milliseconds 500
            exit 
        }
        default { 
            Write-Host ''
            Write-ColorLine '  [!] Gecersiz secim! Lutfen 0-3 arasi bir sayi girin.' Red
            Start-Sleep -Seconds 1 
        }
    }
} while ($true)
