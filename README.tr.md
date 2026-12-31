[English](README.md) | **Türkçe**

# Galaxy S20 FE Snapdragon (SM-G780G, SM-G781B, SM-G7810, SM-G781N, r8q) için One UI 9 (Android 17)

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
| **Desteklenen modeller** | **SM-G780G** (S20 FE, Snapdragon 865, kod adı `r8q`) ve **SM-G781B** (S20 FE 5G, aynı kart); **SM-G7810** (S20 FE 5G, Çin/Hong Kong) ve **SM-G781N** (S20 FE 5G, Kore) de desteklenir, ama telefonda biz denemedik. Bütün modeller için tek ROM ve tek çekirdek |
| **Desteklenmeyen** | SM-G780F (Exynos) ve ABD/Kanada modelleri (SM-G781U, U1, W, V). Donanım ve yazılımları farklıdır, kurmayın; kurulum betiği bunları reddeder |
| **Temel yazılım** | Vendor: G780G stok One UI (BTU); sistem: Galaxy S23 (SM-S911B) One UI 9 |
| **Android** | 17 (SDK 37), One UI 9 |
| **Dil** | Çok dilli; Türkçe ilk açılışta seçilebilir |
| **Çekirdek** | Linux 4.19.325-cip137 ve yeni sürümlerden taşınan çok sayıda bileşen |
| **Root** | BakaSU (KernelSU tabanlı), gömülü; siz izin verene kadar kapalı |
| **Durum** | Tek bir cihazda günlük kullanılıyor. [Bilinen sorunlara](#bilinen-sorunlar) bakın |
| **Son sürüm** | [1.0.3](../../releases/latest) |
| **Telegram grubu** | [t.me/raitoproject](https://t.me/raitoproject) |

---

## 1.0.3 sürümünde neler var

- **1.0.1'de** Raito Kernel uygulaması küçük güncellemeyi (165 MB) sunar; recovery Skyward, OrangeFox ya da TWRP olabilir, uygulama önce kendini 2.6.0'a günceller. Başka sürümden ROM zip'inin tamamını kurun. İki yolda da verileriniz korunur.
- **Düzeltilenler:** microSD kart takılıyken yeniden başlama, Galeri, Samsung Video ve Ses Kaydedici'nin çökmesi, açık renkli kilit ekranında beyaz kalan bildirim simgeleri, Galeri widget'ının ayarları, BakaSU'da modül zip'leri, bazı telefonlarda açılıştan sonraki donma.
- **Daha akıcı hızlı ayarlar**, telefon ısınmışken.
- **Kamera:** Pro, Pro Video ve Portre'de 3x lens, 120 fps'ye kadar 4K (ana kamera), 120 ve 240 fps 1080p.
- **Uygulama kilidi**, Ayarlar → Gelişmiş özellikler'de.
- **Smart View** Samsung olmayan televizyonlarda kopmuyor.
- **Ayarlar araması**, bir ayarı ne demek istediğinizden de bulur.
- **Çekirdek:** yeni Linux'tan 150'den fazla düzeltme; açılışta donan çekirdek recovery'ye yeniden başlar.
- **Hareket akıcılığı** 60 ve 120 Hz sunar; uyarlanabilir mod kaldırıldı, karanlık ekranda titreme yapıyordu.

Bütün sürümler ve değişiklikleri: **[CHANGELOG.tr.md](CHANGELOG.tr.md)**.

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
| S20 FE, S24 Ultra ve S26 Ultra duvar kâğıtları | ✅ | S23'ün kendi duvar kâğıtlarının yanında, etkileşimli olanlar dahil |
| Root (BakaSU) | ✅ | BakaSU v1.0.0 (UAPI 7); yönetici hazır kurulu; root yalnız izin verdiğiniz uygulamalara |
| SuSFS (root'u seçili uygulamalardan gizleme) | ✅ | Çekirdek tarafı hazır; sürümdeki SuSFS modülü v2.4.0'ı kurun |
| NoMount (modül dosyaları bağlamasız) | ✅ | Çekirdek tarafı hazır; [NoMount](https://github.com/maxsteeel/nomount) modülü kullanır |
| Samsung Kamera 17.0 | ✅ | One UI 9 kamerası, S20 FE'ye uyarlandı: EXIF modeli, 0,5x mercek bozulması düzeltmesi, hareketli fotoğraf |
| Yüz tanıma | ✅ | Yüz kaydederken kamera önizlemesi düzeltildi |
| Çekirdekte yalnız Rust Binder | ✅ | C Binder sürücüsü çıkarıldı |
| Küçük ROM güncellemeleri (yalnız değişen kısım) | ✅ | "Raito Kernel" uygulaması 2.6.0 ve Skyward, OrangeFox ya da TWRP; 1.0.1'den sonra |
| Yalnız çekirdek güncellemeleri | ✅ | "Raito Kernel" uygulaması; önceki çekirdeğe dönebilir ve recovery'yi değiştirebilir |
| Now Brief | ✅ | Galaxy S26'dan |
| Fotoğraflarda her zaman HDR anahtarı | ✅ | UN1CA ayarları → Ek ayarlar |
| Google Fotoğraflar'da sınırsız depolama (orijinal kalite) | ✅ | UN1CA'dan, varsayılan açık: UN1CA ayarları → Ek ayarlar → "Unlimited storage on Google Photos". Bir kullanıcı doğruladı |
| Galeri uzun pozlama | ⚠️ | Deneysel |
| Game Booster 9.0 ve Game Booster+ | ✅ | S23 yazılımındaki One UI 9 sürümü |

Çekirdeğin ayrıntıları ve yol haritası [İngilizce sayfada](README.md#kernel).

---

## Kurulum

### Gerekenler

| Ne | Nereden | Ne zaman |
|---|---|---|
| Windows bilgisayar ve USB-C kablo | | Her zaman |
| Samsung USB sürücüsü | [developer.samsung.com/android-usb-driver](https://developer.samsung.com/android-usb-driver) (resmî) | İlk kurulum |
| Odin3 | Samsung yayınlamıyor, birçok sitede var; indirdiğiniz dosyanın sağlama toplamını kontrol edin | Yalnız ilk kurulum |
| Recovery (Skyward) ve vbmeta `.tar.md5` dosyaları | Skyward: [kendi sürümü](https://github.com/YatogamiRaito/skyward/releases/latest); vbmeta: [Releases](../../releases) | Yalnız ilk kurulum |
| Kurulum uygulaması **Raito Kernel Uploader** (`raito-kernel-uploader.exe`) | [Kendi sürümü](https://github.com/YatogamiRaito/raito-kernel-uploader/releases/latest) | Her kurulum ve güncelleme |
| ROM zip'i ve `.sha256` dosyası | [yatogami.com/s20fe](https://yatogami.com/s20fe/?lang=tr) (en yeni sürüm; kurulum uygulaması ve recovery de orada) | Her kurulum ve güncelleme |
| Android platform-tools (adb) | Kurulum uygulaması Google'dan kendisi indirir | Her kurulum ve güncelleme |

ROM recovery'den ADB sideload ile kurulur. Projenin recovery'si **Skyward** [kendi sürümüyle](https://github.com/YatogamiRaito/skyward/releases/latest) yayımlanır (güvenle
denemek için salt okunur imajıyla); ilk kurulum için `vbmeta` dosyaları ROM sürümündedir. Bu rehberdeki her yol (kurulum uygulaması, `adb sideload`,
`adb shell twrp sideload`) OrangeFox ve TWRP'de de çalışır; bunlardan birini kullanıyorsanız değiştirmeniz gerekmez.
Kaynak ve emeği geçenler: [recovery/README.md](recovery/README.md).

**Bu ROM'da OrangeFox R12.0_4 ve sonrasını ya da TWRP 3.7.1_12-9'u açmadan önce yedek alın.** Verilerinizin şifresini çözmeye çalışırlar. Bunu bu ROM'la
denemedik ve kodlarına bakarak verilerin kalıcı olarak okunamaz hâle gelmeyeceğini söyleyemiyoruz. Skyward, S20 FE'de verilerin şifresini çözmez.

### Bu ROM zaten kurulu mu? Güncelleme
Yalnız yeni sürümün zip'i, `.sha256` dosyası ve kurulum uygulaması `raito-kernel-uploader.exe` gerekir. **Odin yok, stok yazılım yok, Format Data yok,
silme yok.** Uygulamalarınız, dosyalarınız ve ayarlarınız korunur. Bu ROM'un daha önceki her sürümünden geçilebilir.
1. Üç dosyayı bilgisayarda aynı klasöre koyun.
2. Telefonu bağlayın (Android açık ve USB hata ayıklama açık, ya da recovery'de).
3. `raito-kernel-uploader.exe`'ye çift tıklayıp **Check the zip and the phone** düğmesine basın ([Kurulum uygulaması](#kurulum-uygulaması)).
4. Bitince Reboot → System ile sistemi başlatın.

> [!CAUTION]
> Recovery'deki **fabrika ayarı / Format Data** (Skyward: Wipe → Factory reset) telefondaki her şeyi siler. Yalnız stoktan ya da
> başka bir ROM'dan ilk kurulum içindir. Güncellemek için asla kullanmayın.

> **SM-G7810 ve SM-G781N:** bu sürümü ya da daha yenisini, aynı sürümün Skyward'ı ile kullanın. Eskileri bu modelleri reddeder. Bu modellerde ilk
> kurulumu biz denemedik; bir sorun çıkarsa lütfen issue açın.

### İlk kurulum (stok yazılımdan)
1. **Her şeyi yedekleyin.** Bu işlem telefonu siler.
   Telefon Android 13 stok yazılımında olmalı (önyükleyici SM-G780G'de `G780GXXU3DVK5`, SM-G781B'de `G781BXXU4GVK6`, SM-G7810'da `G7810ZCU3GVK7` / `G7810ZHU3GVK6`, SM-G781N'de `G781NKSU3FVK6` ya da daha
   yeni); değilse önce güncelleyin.
2. Bootloader kilidini açın: Geliştirici seçenekleri → OEM kilidi açma; sonra indirme (download) modunda Ses Açma tuşuna uzun basın.
   Telefon sıfırlanır.
3. İndirme modunda Odin'i açın, "Auto Reboot" işaretini kaldırın. `Skyward-r8q-…-AP.tar.md5` dosyasını **AP**'ye, modelinizin
   vbmeta dosyasını (`vbmeta-disabled-SM-….tar.md5`, adında modeliniz yazar) **USERDATA**'ya koyup Start'a
   basın. Odin PASS deyince Ses Kısma + Güç ile ekran kapanana kadar basılı tutun, hemen ardından USB kablosu takılıyken Ses Açma +
   Güç'e Skyward görünene kadar basın (önce stok Android açılırsa özel recovery'nin yerine kendi recovery'sini yazar).
4. Skyward'da **Wipe → Factory reset → Keep nothing** seçin ve kaydırarak onaylayın. Şifreleme nedeniyle **yalnız bir kez**,
   stoktan ya da başka bir ROM'dan gelirken gerekir ve her şeyi siler. Skyward'ın fabrika ayarını
   bir S20 FE'de biz çalıştırmadık (2026.12.15'ten önceki sürümlerde bu adım OrangeFox ile yapılıyordu). Hata verip durursa sistemi başlatmayın: ekranda yazanı not edip
   bir issue açın.
5. Kurulum uygulamasını çalıştırın (aşağıda). İlerlemenin %47 civarında "Total xfer: 1.00x" yazısıyla bitmesi normaldir.
6. Sistemi başlatın. İlk açılış birkaç dakika sürer: telefon depolamasını şifreler ve bütün uygulamaları hazırlar. **Samsung logosu
   görünürken telefonu kapatmayın, zorla yeniden başlatmayın.**

**İlk açılış tamamlanmazsa** (Skyward "sistem başlatılamıyor" ekranıyla geri gelirse, telefon sürekli yeniden başlarsa ya da yaklaşık
15 dakika sonra hâlâ logodaysa):
1. Skyward'a dönün: ekran kapanana kadar Ses Kısma + Güç, hemen ardından USB kablosu takılıyken Ses Açma + Güç.
2. Başka bir şey yapmadan günlükleri dışa aktarın (Logs → Export) ve `adb pull /skyward/run/logs` ile bilgisayara alın. Açılışın neden
   durduğunu bunlar gösterir ve yeniden başlatınca silinirler. Lütfen bir issue'ya ekleyin.
3. 4. adımı (**Keep nothing**) yeniden yapıp sistemi başlatın. Fabrika ayarı kurulu ROM'a dokunmaz; zip'i yeniden yüklemek ancak bu
   işe yaramazsa gerekir.

### Kurulum uygulaması
[Raito Kernel Uploader](https://github.com/YatogamiRaito/raito-kernel-uploader/blob/main/README.tr.md) tek bir Windows exe
dosyasıdır, kurulum gerektirmez. Gerekirse adb'yi indirir, bağlı telefonun desteklenen bir model olduğunu ve dosyanın sağlamasını
kontrol eder, önce stok yazılım ya da Format Data gerekip gerekmediğini söyler, recovery'ye geçip zip'i yükler. Skyward ve
OrangeFox'ta aynı şekilde çalışır; hiçbir şeyi silmez ya da biçimlendirmez.

1. `raito-kernel-uploader.exe`'yi [kendi sürümünden](https://github.com/YatogamiRaito/raito-kernel-uploader/releases/latest) indirip
   zip ve `.sha256` dosyasıyla aynı klasöre koyun.
2. Çift tıklayın. Exe imzalı değil; Windows "Windows bilgisayarınızı korudu" derse **Ek bilgi**, sonra **Yine de çalıştır**.
3. **Check the zip and the phone** düğmesine basın. Telefon yeniden başlamadan önce bir kez daha sorar.

Terminalden de çalışır: `raito-kernel-uploader.exe <dosya>.zip`. Telefonda bir sorun olursa aynı penceredeki **Save a log**, issue'ya
eklenecek dosyayı hazırlar.

Telefon açık (USB hata ayıklama etkin), recovery'de ya da zaten sideload ekranında olabilir (uygulama bu durumda modeli onaylamanızı ister).

Zip beklenirken Skyward kendi sideload sayfasını gösterir; OrangeFox **"Installing OTA..."**, "Running OpenRecoveryScript" ve
"Starting ADB sideload feature..." yazar. Bu hata değildir. Windows telefonu bu modda görmezse uygulama Windows'un ne gördüğünü (`USB:` ile başlayan satırlar) ve ne yapılacağını
yazar: kabloyu çıkarıp yeniden takın (gerekirse USB-C ucunu ters çevirin) ya da `SAMSUNG_Android` aygıtının sürücüsünü düzeltin.
Yine olmazsa çıktının tamamını bir issue'ya yapıştırın.

Gönderim bitince kurulumun hatasız bittiğini telefonda kontrol edin (Skyward: sonuç sayfası; OrangeFox: günlüğün sonu; uygulama
OrangeFox'u sideload ekranından kendisi çıkarır), sonra Reboot → System seçin.

---

## Bilinen sorunlar

- **Banka uygulamaları:** güvenlik denetimi sıkı olan bazı banka uygulamaları bu sürümde açılmayabilir.
- **BakaSU yöneticisi:** birlikte gelen sürümde kalın. GitHub'dan ya da başka yerden BakaSU veya KernelSU yöneticisi kurmayın:
  çekirdek yalnız ROM'un anahtarıyla imzalı, birlikte gelen yöneticiyi kabul eder. Güncelleme denetimi kapalıdır.
- **Bir root modülü telefonun açılmasını engellerse:** Samsung logosu görünürken ses kısma tuşuna birkaç kez basın. O açılışta
  modüller devre dışı kalır, modülü kaldırabilirsiniz.
- **Zygisk:** GKI çekirdek modülü yükleyen modüller (ör. YukiZygisk) bu 4.19 çekirdekte çalışamaz; Zygisk Next çalışır.
- Günlükte bazı zararsız SELinux kayıtları görülür (vendor ve Knox hizmetlerinin izinli olmadıkları hizmet ya da ayarları sorgulaması).

---

## Kaynak kod ve lisans

Çekirdek **GPL-2.0**, derleme sistemi **GPL-3.0** lisanslıdır. Kaynaklar, derleme adımları ve teşekkürler
[İngilizce sayfada](README.md#license-and-source-code); çekirdek kaynağı
[YatogamiRaito/s20fe-kernel](https://github.com/YatogamiRaito/s20fe-kernel) deposundadır.

Samsung yazılım bileşenleri Samsung'a aittir. Bu projenin Samsung ile bağlantısı yoktur.
