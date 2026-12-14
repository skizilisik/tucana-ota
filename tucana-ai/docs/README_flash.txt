One UI 8 Port (tucana) - Samsung Capture / ekran görüntüsü önizlemesi düzeltmesi

SORUN
- ROM'da com.samsung.android.app.smartcapture (Samsung Capture) yok.
- Bu yüzden ekran görüntüsü alınınca sadece ses çıkıyor, önizleme ve Paylaş/Düzenle butonları görünmüyor.
- APatch modülü ile sistem uygulaması kurulamıyor (modül mount edilmiyor), bu yüzden APK doğrudan /system içine flaşlanıyor.

DOSYALAR
- SmartCapture_SystemInstall.zip  : Kurulum (APK + ayrıcalık izinleri)
- SmartCapture_Remove.zip         : Geri alma / bootloop kurtarma
- com.samsung.android.app.smartcapture_6.2.45.2-...apk : Orijinal APK (yedek)
- settings_before_flash.txt       : Şu anki aktif ayarların yedeği + geri kurma komutları

KURULUM (kurtarma / recovery)
1) Telefonu recovery'e alın (XDA konusundaki custom recovery veya TWRP).
2) Install / Apply update -> SmartCapture_SystemInstall.zip seçin ve flaşlayın.
3) Reboot -> System.
4) Açılıştan sonra ADB ile kontrol:
   adb shell pm path com.samsung.android.app.smartcapture
   -> /system/system_ext/priv-app/SmartCapture/SmartCapture.apk dönmeli.
   adb shell dumpsys package com.samsung.android.app.smartcapture | grep -i -E "MANAGE_ACTIVITY_TASKS|RETRIEVE_WINDOW_CONTENT"
   -> granted=true olmalı.
5) Ekran görüntüsü alın: önizleme + Paylaş/Düzenle butonları görünmeli.

BOOTLOOP / SORUN OLURSA
1) Recovery'e dönün.
2) SmartCapture_Remove.zip flaşlayın.
3) Reboot.
4) Gerekirse settings_before_flash.txt içindeki ADB komutlarını çalıştırın.

NOTLAR
- /data wiped edilmediği için mevcut ayarlar (performans, navigasyon, vs.) korunur.
- Zip EROFS / system分区 için hazırlandı; recovery'niz /system'i rw mount edebilmelidir.
- Flash işlemi dm-verity/avb uyarısı verebilir; custom recovery genelde bunu hallediyor.

Korunan performans ayarları:
  restricted_device_performance = 0,0
  sem_enhanced_cpu_responsiveness = 1
  port_rendimiento = 1
