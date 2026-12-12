# AutoLight
Klavye, mouse, kulaklık ve fan gibi RGB aygıtlarını otomatik algılayan hafif ışık kontrol uygulaması (Windows).
Işık motoru olarak OpenRGB kullanır ve kuruluma gömülü gelir (GitHub derlemesi otomatik indirir).

**Kurulum:** Actions → Build → Artifacts → `AutoLight-Setup.exe` (veya Releases).
**Özellikler:** otomatik aygıt tanıma · destek maskesi · sanal klavye (Tam/TKL/%60 otomatik) · tuş/bölge/çoklu tuş renkleri ·
AFK modu (20 sn, yön/renk/hız) · hızlı panel (Ctrl+Alt+L) · Windows ile başlat (kayıt defteri) · otomatik yeniden bağlanma · hata günlüğü.
**Dosyalar:** `AutoLight.py` arayüz+motor · `kblayout.py` · `winint.py` · `safety.py` · `build.ps1` · `installer.iss`
**Günlük:** `%APPDATA%\AutoLight\autolight.log`
