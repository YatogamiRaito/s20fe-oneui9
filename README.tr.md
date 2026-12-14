[English](README.md) | **Türkçe**

# Galaxy S20 FE Snapdragon (SM-G780G, r8q) için One UI 9 (Android 17)

**Snapdragon** işlemcili Galaxy S20 FE için resmî olmayan One UI 9 / Android 17 sürümü. [UN1CA](https://github.com/salvogiangri/UN1CA)
tabanlıdır ve büyük ölçüde güncellenmiş özel bir çekirdekle gelir.

> [!WARNING]
> Resmî olmayan yazılımdır. Bootloader kilidini açmak **telefonunuzdaki her şeyi siler** ve **Knox'u kalıcı olarak bozar** (Samsung Pay,
> Güvenli Klasör ve bazı Samsung hizmetleri bir daha çalışmaz). Önce her şeyi yedekleyin. Kurulumun sorumluluğu size aittir.

> [!IMPORTANT]
> **Bu ROM kendi çekirdeği [s20fe-kernel](https://github.com/YatogamiRaito/s20fe-kernel) için hazırlandı ve yalnız onunla çalışır.**
> Çekirdek her sürümün içinde gelir; başka bir çekirdekle (stok UN1CA, Wraith, başka KernelSU derlemeleri ya da başka bir 4.19 çekirdek)
> değiştirmeyin. Sistem tarafı, diğer S20 FE çekirdeklerinde olmayan özellik ve düzeltmelere göre geliştirildi ve test edildi:
> - **RAM Plus ve zram yeniden sıkıştırma:** yeniden sıkıştırılmış sayfaların RAM Plus takas dosyasına yazılması yalnız bu
>   çekirdekteki bir düzeltme sayesinde güvenlidir. Başka çekirdekte takastaki uygulama belleği bozulabilir.
> - **Chrome ve diğer Chromium uygulamaları:** Android 17 bunların yerel korumalı alanını yeni bir zygote'ta (`zygote_next`)
>   çalıştırır. Bu çekirdekte çalışır. Başka çekirdeklerde (Wraith ile bildirildi) alt süreç çökebilir; system_server da
>   yaklaşık bir dakika sonra watchdog tarafından yeniden başlatılır.
> - **Ağ:** Android 17 BPF ağ yükleyicisi yalnız kendini 5.10 ya da daha yeni gösteren çekirdeklerde başlar; bu çekirdek öyle gösterir.
>
> Başka bir çekirdekle ya da bu yamalar başka bir ROM'da kullanılırken görülen sorunlar bu projenin hatası değildir.

| | |
|---|---|
| **Desteklenen model** | **SM-G780G** (S20 FE, Snapdragon 865, kod adı `r8q`); denenen tek model |
| **Desteklenmeyen** | SM-G780F (Exynos) ve SM-G781x (5G). Donanım ve yazılımları farklıdır, kurmayın |
| **Temel yazılım** | Vendor: G780G stok One UI (BTU); sistem: Galaxy S23 (SM-S911B) One UI 9 |
| **Android** | 17 (SDK 37), One UI 9 |
| **Dil** | Çok dilli; Türkçe ilk açılışta seçilebilir |
| **Çekirdek** | Linux 4.19.325-cip137 ve yeni sürümlerden taşınan çok sayıda bileşen |
| **Root** | BakaSU (KernelSU tabanlı), gömülü; siz izin verene kadar kapalı |
| **Durum** | Tek bir cihazda günlük kullanılıyor. [Bilinen sorunlara](#bilinen-sorunlar) bakın |
| **Son sürüm** | [2026.12.13](../../releases/latest) |

---

## 2026.12.13 sürümünde neler var

- **Root artık çalışıyor, BakaSU ile.** 2026.12.12'de çekirdek birlikte gelen KernelSU Next yöneticisini tanımıyordu, bu yüzden
  uygulamalara root verilemiyordu. 2026.12.13 bunu düzeltiyor ve [BakaSU](https://github.com/ReSukiSU/ReSukiSU)'ya (eski adı
  ReSukiSU) geçiyor; BakaSU etkin olarak geliştirilen bir KernelSU çatallaması. Yönetici uygulaması ("BakaSU") hazır kurulu gelir.
  Siz izin verene kadar root kapalıdır: yöneticide izin vermediğiniz hiçbir uygulama root alamaz.
  - 2026.12.12'den güncelliyorsanız: KernelSU Next uygulamasının yerini BakaSU alır. Verdiğiniz root izinleri korunur. Kurulu
    modüller yerinde kalır, ama her modül BakaSU ile denenmedi; sorun çıkaran olursa BakaSU'dan yeniden kurun.
  - GitHub'dan ya da başka yerden BakaSU veya KernelSU yöneticisi **kurmayın**: çekirdek yalnız ROM'un anahtarıyla imzalı, birlikte
    gelen yöneticiyi kabul eder. Güncelleme denetimi kapalıdır.
  - Bir modül telefonun açılmasını engellerse Samsung logosu görünürken ses kısma tuşuna birkaç kez basın: o açılışta modüller
    devre dışı kalır, modülü kaldırabilirsiniz.
- **Kurulum ekranı ve ilk açılış sayfası** artık ROM'un adını ve destek adresini gösteriyor.
- **Raito Kernel uygulaması** (eski adıyla "Kernel updates"): indirme ilerlemesi ve daha anlaşılır mesajlarla yeni görünüm, Hakkında
  sayfası ve daha güvenli çekirdek kurulumu (eski indirmeler önce silinir, recovery uygulamanın seçtiği paketi kurduğunu denetler).
- **S20 FE işlemcisi için derlenen kod (ARMv8.2):**
  - Android'in uygulama çalışma ortamı artık sade ARMv8.0 yerine işlemcinin özellikleri (CRC32, LSE atomikleri, FP16, nokta çarpımı)
    için derliyor. Sistem çerçevesi ilk açılışta geçer; uygulamalar güncellendikçe ya da arka planda iyileştirildikçe geçer.
  - Çekirdek: f2fs, ext4 ve EROFS'un kullandığı CRC32/CRC32C sağlama toplamları artık işlemcinin CRC32 komutlarıyla hesaplanıyor
    (Linux 4.20'den taşındı); çekirdeğin C ve Rust kodu SM8250 işlemcisi için derleniyor. Rust binder artık LSE atomik komutlarını kullanıyor.
  - Bunlar donanımı doğru kullanmak içindir; telefonun belirgin şekilde hızlanmasını beklemeyin.
- **Çekirdek günlüğü:** çekirdek günlük tamponu artık 4 MiB; açılışın tamamını tutar (hata bildirimleri için faydalı).

## 2026.12.12 sürümünde gelenler

- **Çekirdek güncellemeleri uygulaması:** yalnız çekirdek değişen güncellemeler tüm ROM'u kurmadan yeni "Kernel updates"
  uygulamasından kurulabilir.
- **Galaxy S26'dan Now Brief ve Akıllı öneriler.**
- **Kamera:** UN1CA ayarları → Ek ayarlar → "Fotoğraflarda her zaman HDR uygula" anahtarı (stok S20 FE seçeneği); ön kameradaki
  32 MP düğmesi yalnız 3:4'te, yani boyutu gerçekten değiştirdiği yerde görünür; Kamera Asistanı'nda otomatik lens geçişi kapatılabilir.
- **Çekirdek:** blok katmanının daha büyük kısmı yeni sürümlere taşındı (block, blk-mq, loop, device mapper, SCSI); seccomp ve
  zram güncellemeleri.
- **Kurulum:** ROM artık SM-G780G dışındaki modellere kurulmayı reddediyor.

Tüm değişiklikler ve gerekçeleri: [CHANGES.md](CHANGES.md) (İngilizce). Önceki sürümler: [Releases](../../releases).

---

## Özellikler

| Özellik | Durum | Not |
|---|---|---|
| One UI 9 / Android 17 | ✅ | Galaxy S23'ten uyarlandı |
| Ekran içi optik parmak izi | ✅ | S20 FE paneline göre düzeltildi |
| Arama, VoLTE, VoWiFi, mobil veri | ✅ | |
| Wi-Fi, Wi-Fi 6 erişim noktası, Bluetooth, NFC | ✅ | |
| Depolama paylaşımı (SMB) | ✅ | Çekirdek içi SMB sunucusu |
| RAM Plus | ✅ | 12 GB'a kadar |
| Eldiven modu (dokunma hassasiyeti) | ✅ | |
| HDR efekti / video iyileştirici | ✅ | |
| Düşük ısı modu | ✅ | İşlemci ve GPU üst hızını sınırlar |
| Google Play sistem güncellemeleri | ✅ | |
| GPS / A-GPS (XTRA) | ✅ | |
| Uygulamalarda video oynatma (ör. X) | ✅ | Kod çözücü hatası düzeltildi |
| Smart View ve kablosuz DeX | ✅ | Gri ekran düzeltildi |
| Belge tarama (Samsung Notes) | ✅ | Sayfa otomatik bulunur ve düzleştirilir |
| Gece fotoğrafı | ✅ | Samsung gece işleme adımı geri geldi |
| Diğer kamera uygulamalarında gece modu (ör. Instagram) | ✅ | Ön ve arka kamera tek kare kullanır |
| Root (BakaSU) | ✅ | Yönetici hazır kurulu; root yalnız izin verdiğiniz uygulamalara |
| Yalnız çekirdek güncellemeleri | ✅ | "Kernel updates" uygulaması |
| Now Brief | ✅ | Galaxy S26'dan |
| Fotoğraflarda her zaman HDR anahtarı | ✅ | UN1CA ayarları → Ek ayarlar |
| Galeri uzun pozlama | ⚠️ | Deneysel |
| Game Booster+ | ❌ | Bilinen sorunlara bakın |

Çekirdeğin ayrıntıları ve yol haritası [İngilizce sayfada](README.md#kernel).

---

## Kurulum

### Gerekenler

| Ne | Nereden | Ne zaman |
|---|---|---|
| Windows bilgisayar ve USB-C kablo | | Her zaman |
| Samsung USB sürücüsü | [developer.samsung.com/android-usb-driver](https://developer.samsung.com/android-usb-driver) (resmî) | İlk kurulum |
| Odin3 | Samsung yayınlamıyor, birçok sitede var; indirdiğiniz dosyanın sağlama toplamını kontrol edin | Yalnız ilk kurulum |
| OrangeFox recovery ve vbmeta `.tar` dosyaları | [Releases](../../releases) | Yalnız ilk kurulum |
| `install.ps1`, ROM zip'i ve `.sha256` dosyası | [Releases](../../releases) | Her kurulum ve güncelleme |
| Android platform-tools (adb) | `install.ps1` Google'dan kendisi indirir | Her kurulum ve güncelleme |

### Bu ROM zaten kurulu mu? Güncelleme
Yalnız yeni sürümün zip'i, `.sha256` dosyası ve yeni `install.ps1` gerekir. **Odin yok, stok yazılım yok, Format Data yok,
silme yok.** Uygulamalarınız, dosyalarınız ve ayarlarınız korunur. Bu ROM'un daha önceki her sürümünden geçilebilir.
1. Üç dosyayı bilgisayarda aynı klasöre koyun.
2. Telefonu bağlayın (Android açık ve USB hata ayıklama açık, ya da OrangeFox'ta).
3. `powershell -ExecutionPolicy Bypass -File install.ps1 -Zip .\<dosya>.zip` komutunu çalıştırın ([Kurulum betiği](#kurulum-betiği)).
4. Bitince Reboot → System ile sistemi başlatın.

> [!CAUTION]
> OrangeFox'taki **Format Data** onay için `yes` yazdırır. Bu, telefondaki her şeyi siler. Yalnız stoktan ya da başka bir
> ROM'dan ilk kurulum içindir. Güncellemek için asla kullanmayın.

### İlk kurulum (stok yazılımdan)
1. **Her şeyi yedekleyin.** Bu işlem telefonu siler.
   Telefon Android 13 stok yazılımında olmalı (önyükleyici `G780GXXU3DVK5` ya da daha yeni); değilse önce güncelleyin.
2. Bootloader kilidini açın: Geliştirici seçenekleri → OEM kilidi açma; sonra indirme (download) modunda Ses Açma tuşuna uzun basın.
   Telefon sıfırlanır.
3. İndirme modunda Odin'i açın, "Auto Reboot" işaretini kaldırın. `OrangeFox-R12.0_3-Unofficial-r8q.tar` dosyasını **AP**,
   `vbmeta_disabled_G780G.tar` dosyasını **USERDATA** alanına koyup Start'a basın. Ardından Ses Açma + Güç tuşlarıyla doğrudan
   recovery'ye girin (önce stok Android açılırsa özel recovery'nin yerine kendi recovery'sini yazar).
4. Recovery'de **Wipe → Format Data** yapın ve `yes` yazın. Şifreleme nedeniyle gereklidir ve telefondaki her şeyi siler. **Yalnız bir kez**, stoktan ya
   da başka bir ROM'dan gelirken yapılır.
5. Kurulum betiğini çalıştırın (aşağıda). İlerlemenin %47 civarında "Total xfer: 1.00x" yazısıyla bitmesi normaldir.
6. Sistemi başlatın. İlk açılış birkaç dakika sürer.

### Kurulum betiği
`install.ps1` gerekirse adb'yi indirir, bağlı telefonun SM-G780G olduğunu ve dosyanın sağlamasını kontrol eder, recovery'ye geçip zip'i
yükler. Hiçbir şeyi silmez ya da biçimlendirmez. Zip'i ve `.sha256` dosyasını betikle aynı klasöre koyup çalıştırın:

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1 -Zip .\<dosya>.zip
```

Telefon açık (USB hata ayıklama etkin), recovery'de ya da zaten sideload ekranında olabilir (betik bu durumda modeli onaylamanızı ister).

Zip beklenirken OrangeFox **"Installing OTA..."**, "Running OpenRecoveryScript" ve "Starting ADB sideload feature..." yazar. Bu
hata değildir. Windows telefonu bu modda görmezse betik Windows'un ne gördüğünü (`USB:` ile başlayan satırlar) ve ne yapılacağını
yazar: kabloyu çıkarıp yeniden takın (gerekirse USB-C ucunu ters çevirin) ya da `SAMSUNG_Android` aygıtının sürücüsünü düzeltin.
Yine olmazsa çıktının tamamını bir issue'ya yapıştırın.

Gönderim bitince betik sideload ekranından kendisi çıkar. OrangeFox günlüğünün hatasız bittiğini kontrol edip Reboot → System seçin.

---

## Bilinen sorunlar

- **6 GB modeller:** bu sürüm 6 GB telefonlarda stok S20 FE bellek sınırlarını kullanır (8 GB telefonlarda değişiklik yok). Yalnız
  8 GB telefonda denendi; 6 GB kullanıcılarının geri bildirimini bekliyoruz. Uygulamalar sık yeniden yükleniyorsa ya da telefon
  takılıyorsa lütfen bir issue açın.
- **Diğer uygulamalarda gece fotoğrafı** (ör. Instagram) tek kareyle çekilir, bu yüzden Samsung Kamera'dakinden daha gürültülü
  olabilir. Bu uygulamalarda çok kareli işleme telefonu yeniden başlatıyordu (bu portun eski One UI 8 sürümlerinde de oluyordu).
- **Banka uygulamaları:** bazı banka uygulamaları bu sürümde açılmayabilir.
- **BakaSU yöneticisi:** birlikte gelen sürümde kalın. Çekirdek başka yönetici derlemelerini kabul etmez (yukarıya bakın).
- **Game Booster+** çöküyor (Galaxy Store'un eski önbellek verisi).
- TV'ye fotoğraf/video gönderme (medya paylaşımı) henüz denenmedi.
- Günlükte kamera ve DRK hizmetlerinden gelen bazı zararsız SELinux kayıtları görülür.

---

## Kaynak kod ve lisans

Çekirdek **GPL-2.0**, derleme sistemi **GPL-3.0** lisanslıdır. Kaynaklar, derleme adımları ve teşekkürler
[İngilizce sayfada](README.md#license-and-source-code); çekirdek kaynağı
[YatogamiRaito/s20fe-kernel](https://github.com/YatogamiRaito/s20fe-kernel) deposundadır.

Samsung yazılım bileşenleri Samsung'a aittir. Bu projenin Samsung ile bağlantısı yoktur.
