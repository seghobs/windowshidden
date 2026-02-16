# Windows 10 Filigran (Watermark) Gizleme Aracı

Windows 10'da "Windows'u Etkinleştir" filigranını gizlemek için otomatik araç.

## 🚀 Özellikler

- Windows etkinleştirme filigranını gizler
- Windows güncellemelerinden sonra otomatik olarak tekrar uygular
- Sistem başlangıcında sessizce çalışır
- Bilgisayara zarar vermez, güvenlidir

## 📋 Gereksinimler

- Windows 10
- PowerShell 5.0 veya üzeri

## 🔧 Kurulum

### Yöntem 1: Otomatik Kurulum (Önerilen)

1. `kur.bat` dosyasına sağ tıklayın
2. **"Yönetici olarak çalıştır"** seçeneğini seçin
3. Kurulum tamamlandığında bilgisayarınızı yeniden başlatın

### Yöntem 2: Manuel Kurulum

1. `HideWatermark.ps1` dosyasını `Belgeler` klasörünüze kopyalayın
2. `HideWatermark.bat` dosyasını Başlangıç klasörünüze kopyalayın:
   ```
   %APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup
   ```
3. Bilgisayarınızı yeniden başlatın

## 🗑️ Kaldırma

`kaldir.bat` dosyasını yönetici olarak çalıştırın veya manuel olarak:

1. `Belgeler\HideWatermark.ps1` dosyasını silin
2. Başlangıç klasöründeki `HideWatermark.bat` dosyasını silin
3. Bilgisayarınızı yeniden başlatın

## 📁 Dosyalar

| Dosya | Açıklama |
|-------|----------|
| `HideWatermark.ps1` | Ana PowerShell scripti |
| `HideWatermark.bat` | Başlangıç batch dosyası |
| `kur.bat` | Kurulum başlatıcı (çift tıkla) |
| `KurulumMenu.ps1` | Renkli kurulum menüsü |
| `kaldir.bat` | Kaldırma scripti |

## ⚠️ Uyarılar

- Bu araç sadece filigranı gizler, Windows'u etkinleştirmez
- Microsoft güncellemeleri bu ayarları sıfırlayabilir (otomatik düzeltilir)
- Kalıcı çözüm için geçerli bir Windows lisansı satın almanız önerilir

## 🔒 Güvenlik

Bu araç:
- ✅ Sistem dosyalarını değiştirmez
- ✅ Sadece kayıt defteri ayarlarını düzenler
- ✅ Performansı etkilemez
- ✅ İstediğiniz zaman kaldırılabilir

## 📜 Lisans

MIT License - Özgürce kullanabilir ve paylaşabilirsiniz.

## 🤝 Katkıda Bulunma

Pull request'ler kabul edilir. Büyük değişiklikler için önce bir issue açın.
