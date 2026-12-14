# ROM Degisiklik Kaydi (canli dokuman)
Son guncelleme: 2026-12-14

Taban: oneui8-tucana-XMF4XXXS1AZK9-202611161431-complete.zip (chemusqui1 portu)
Bizim surum: XMF4XXXS1AZK9-AI1 (skizilisik)

---

## 1) EKLENENLER

### AI paketleri (kaynak: One UI 8 / Android 16 calisan N10-S22 portu)
| Paket | Konum | Boyut |
|---|---|---|
| PhotoEditor_AIFull | system/priv-app | 88 MB |
| PhotoRemasterService | system/priv-app | 78 MB |
| OCRDataProvider (+sdk.ocr) | system/app | 149 MB |
| VisionIntelligence 3.7 | system/app | 26 MB |
| Moments | system/priv-app | 10 MB |
| SemanticSearchCore (ssco) | system/priv-app | 69 MB |
| LiveEffectService | system/priv-app | 49 MB |
| SingleTakeService | system/priv-app | 33 MB |
| EnvironmentAdaptiveDisplay (sead) | system/priv-app | 1.6 MB |
| AiWallpaper | product/priv-app | 14 MB |
| ilgili privapp/signature permission XML'leri | system/etc/permissions | - |

### Uygulamalar
- SmartCapture (N10 surumu 6.0.34.1) -> system/priv-app + privapp izin XML
- APatch Manager -> system/app (+ native lib'leri system/lib64'e)
- MiRemote -> system/app
- Play Integrity Checker (split: base + ar + tr + xxhdpi) -> system/app

### Framework yamalari (services.jar)
1. `WindowState.isSecureLocked()` -> her zaman false (guvenli uygulamalarda ekran goruntusu serbest)
2. ASKS bypass: `verifyASKStokenForPackage` sonrasi sonuc -1'e zorlanir (AASA reddini atlar)
3. AppOps kalici: `AppOpsCheckingServiceImpl.getPackageMode` -> smartcapture icin MODE_ALLOWED

### floating_feature.xml
- `SEC_FLOATING_FEATURE_COMMON_DISABLE_NATIVE_AI` = FALSE (portta TRUE idi)
- N10'dan 10 AI bayragi (AI_VERSION, AI_AGENT, GENAI LLM, offline language model, semantic search, smart suggestions widget vb.)

### Bolum duzeni
- system partition: 4,043,284,480 -> 5,899,997,184 (super'daki bos alanla; hicbir uygulama silinmedi)

---

## 2) CIKARILANLAR
- SamsungSmartSuggestions (surekli NPE ile cokuyordu; kalici kaldirildi)
- (Deneysel) PhotoEditor_Full - AIFull aktif olsun diye bazi varyantlarda cikarildi

## 3) DENENEN AMA YAPILMAYANLAR
- KernelSU Next kernel entegrasyonu: KSU Next 3.x 4.x kernel destegini biraktigi icin onlarca yama sonrasi SELinux politika farklarinda durdurdu. APatch kullaniliyor.
- Modes and Routines'a yan tus cift basma: ADB'den dogrudan eklenemiyor; Good Lock/RegiStar ile yapilabilir.

## 4) BILINEN SORUNLAR
| Sorun | Durum |
|---|---|
| Galeri AI simgesi | ✅ G6'da VAR (PhotoEditor_AIFull aktif olunca). AI ozellikleri icin Samsung hesabi gerekiyor (giris basarisiz) |
| Galeri "T" metin modunda native cokme | std::out_of_range (native lib) - arastirilacak |
| Samsung Account girisi (AUT_1084) | deviceUniqueID DUIDUtil (IMEI/hat) bos donuyor - arastirilacak |
| Smart Switch | ROM'a gomuldu, test edilmedi |
| SIM2 varsayilan scripti | SIM takilinca test edilecek |
| APatch Manager /data silinince /data/adb bos | Reboot sonrasi daemon yeniden olusturur |

## 5) DOGRULANAN TESTLER
- Saf repack imaji (xattr korunarak) -> acildi (kok neden: fsck.erofs --xattrs olmadan SELinux etiketleri kayboluyordu)
- G4 imaji -> acildi; ekran yakalama, MiRemote, API checker, APatch normal
- G6 imaji -> acildi; Galeri AI simgesi VAR, ekran goruntusu duzenleme/paylasma sorunsuz. **G6 = yeni baz surum**
- G7 imaji (IMEI fallback'li framework) -> acildi; Samsung hesabi girisi HALA basarisiz (sifre sonrasi "isleme basarisiz")

## 7) YAPILACAKLAR (TODO - oncelik sirasi)
1. [devam] **Samsung hesabi / Galaxy Store girisi** - `AUT_1084`, deviceUniqueID null.
   Yapilan: TelephonyManager.getImei(I)/getDeviceId(I) slot fallback yamasi hazirlandi -> G7 test edilecek.
2. **MiCamera dili** - sistem dili Turkce secilse de MIUI Kamera Ingilizce kaliyor.
   Not: MiuiCamera portu MIUI tabanli; dil kaynaklari/locale config eksik olabilir. Duzeltme icin APK icindeki res/values-tr veya locale ayari incelenecek.
3. **Galeri T (metin) modu** - `libSmartScan.camera.samsung.so` NNet::init_net_options native cokmesi.
   BULGU: tucana'daki lib 395 KB (stub), N10'daki tam surum 7.1 MB -> `ai\n10..` altinda N10 lib'i alindi.
   Sirada: G8 imajinda N10 lib'iyle degistirip test etmek (+ /system/saiv/textrecognition icerigini karsilastirmak).
4. **Smart Switch** - ROM'a gomuldu, acildi ama fonksiyon testi yapilmadi.
5. **SIM2 varsayilan** - SIM takilinca `98_sim2.sh` test edilecek.
6. **AppOps kalici yama** - services_v3 ile gomuldu; temiz kurulumda dogrulanacak.
7. **One UI 8.5 / 9 portu** - A71 (ayni SoC, 4.14 kernel) portlari referans; S10 Android 17 calistiriyor.
8. **Creative Studio** - kaynak cihazda bulunamadi (One UI 9 cihazi baglanirsa bakilir).

## 6) BUILD PIPELINE (ozet)
1. ROM zip -> system.new.dat.br cikar -> brotli -d -> sdat2img -> system.img
2. sudo fsck.erofs --xattrs --extract -> system_root (D: uzerinde degil, WSL ext4'te calis!)
3. Enjeksiyon + mkfs.erofs -b 4096 -zlz4
4. img2simg -> img2sdat -> brotli q6
5. faz4_*.py -> zip (tarih damgasi + updater metinleri) -> bake_boot.py -> final zip
6. Test: fastbootd (hizli) / recovery sideload (dagitim)
