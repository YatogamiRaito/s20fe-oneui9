# Sürüm geçmişi

Galaxy S20 FE için Raito ROM'un bütün sürümleri, en yenisi üstte. İndirmeler ve sağlama toplamları [Releases](../../releases) sayfasında.
Önceki herhangi bir sürümden güncellemek verilerinizi korur: [Güncelleme](README.tr.md#bu-rom-zaten-kurulu-mu-güncelleme).
ROM'un stok yazılımı neden değiştirdiği: [CHANGES.md](CHANGES.md) (İngilizce). English: [CHANGELOG.md](CHANGELOG.md).

## 1.0.3

_30 Aralık 2026 · çekirdek [`bb6375542848`](https://github.com/YatogamiRaito/s20fe-kernel/commit/bb6375542848)_

1.0.1'den, Raito Kernel uygulamasında küçük güncelleme (165 MB) olarak gelir; recovery Skyward, OrangeFox ya da TWRP olabilir. Başka sürümden ROM zip'inin tamamı kurulur.
İki yolda da verileriniz korunur. 1.0.2 yayımlanmadı.

### 1.0.3'te yapılanlar
- **microSD kart:** Kart takılıyken telefonun yeniden başlaması düzeldi (1.0.0 ve 1.0.1'de vardı) (çekirdek [#5](https://github.com/YatogamiRaito/s20fe-kernel/pull/5), bildiren ve düzelten [panehesy](https://github.com/panehesy))
- **Güncelleme:** Küçük ROM güncellemeleri artık OrangeFox ve TWRP ile de, doğrudan 1.0.1'den kuruluyor; Raito Kernel uygulaması hangi recovery'nin kurulu olduğunu ve güncellemeyi kurup kuramayacağını gösterir (uygulama 2.6.0)
- **Kilit ekranı:** Açık renkli duvar kâğıdında bildirim simgeleri yeniden koyu; "Simgeler" görünümünde beyaz kalıyordu
- **Hızlı ayarlar:** Isınmış telefonda panel, ısı nedeniyle konan hız sınırı olmadan açılır; her seferinde birkaç saniye ve en çok 45 °C'ye kadar
- **Ses Silgisi:** Galeri, Samsung Video ve Ses Kaydedici'nin oynatırken çökmesi düzeltildi; özellik artık çalışıyor
- **Galeri widget'ı:** Android widget'ı arka planda kapattığında ayarlarının kendiliğinden kapanması düzeltildi
- **Açılış:** Güvenli öğesi NXP olmayan daha çok telefonda açılıştan sonraki donma düzeltildi
- **Açılış:** İlk üç dakikada donan çekirdek, ekran karanlık kalmadan recovery'ye yeniden başlar
- **Açılış:** Sorunsuz bir açılıştan kısa süre sonraki çökme artık telefonu recovery'ye göndermiyor
- **Kamera:** Pro, Pro Video ve Portre'de 3x lens, 120 fps'ye kadar 4K (ana kamera), 120 ve 240 fps 1080p ([#9](https://github.com/YatogamiRaito/s20fe-oneui9/pull/9), [gagzr](https://github.com/gagzr))
- **Kamera:** Expert RAW'da 1x ile 3x arasında geçerken lens artık tık sesi çıkarmaz ([çekirdek #3](https://github.com/YatogamiRaito/s20fe-kernel/pull/3), [gagzr](https://github.com/gagzr))
- **BakaSU:** Başka bir dosya yöneticisi uygulamasından seçilen modül zip'i artık kuruluyor; önceden BakaSU dosyaya erişemiyordu
- **Uygulama kilidi:** Samsung'un uygulama kilidi artık Ayarlar → Gelişmiş özellikler'de; Samsung bunu yalnız Çin modellerinde gösteriyor
- **Smart View:** Samsung olmayan televizyonlarda telefon döndürülünce ya da "Bağlı cihazda tam ekran" seçilince bağlantı kopuyordu
- **Ayarlar:** Arama, bir ayarı yalnız adından değil, ne demek istediğinden de bulur (Almanca, İngilizce, İspanyolca, Fransızca, İtalyanca, Japonca, Korece, Portekizce, Çince)
- **Ekran:** Hareket akıcılığı, stok S20 FE'deki gibi 60 ve 120 Hz sunar. Uyarlanabilir mod kaldırıldı; karanlık ekranda titreme yapıyordu
- **Çekirdek:** Yeni Linux'tan 150'den fazla düzeltme; biri, diskin sıfırlanan bölümünden eski verinin okunması
- **Root:** NoMount 2.4.1
- **Kurulum:** Verified Boot hâlâ açıksa ROM zip'i hiçbir şey yazmadan durur

**1.0.0 ve 1.0.1 ile gelenler:**

### Eklenenler
- **Güncelleme:** Raito Kernel uygulamasında küçük ROM güncellemeleri: yalnız değişen kısım iner
- **Kamera:** Expert RAW'a hazır; uygulamanın kendisi ROM'da yok ([#8](https://github.com/YatogamiRaito/s20fe-oneui9/pull/8), [gagzr](https://github.com/gagzr))
- **Arama:** Aramalarda Canlı Altyazı
- **Oyun:** Oynarken USB Power Delivery'yi duraklatma
- **Pil:** Uyarlamalı ve En yüksek koruma, %80-95 arası sınırla
- **Wi-Fi:** Destekleyen yönlendiricilerde Target Wake Time

### Değişenler
- **Çekirdek:** Daha yeni altyapı, Linux 5.15'e kadar (9.349 upstream commit)
- **Uygulamalar:** Sistem uygulamaları derlenmiş gelir; güncellemeden sonraki ilk günler yavaş geçmez
- **One UI:** Daha akıcı bildirim paneli ve ana ekran
- **Bellek:** 8 GB bellekli telefonlar kullanılmayan uygulamaların daha fazlasını açık tutabilir
- **Root:** Daha güçlü uygulama gizleme; root yöneticisi sıradan uygulamalardan her zaman gizli
- **USB:** Realtek yongalı Ethernet bağdaştırıcıları upstream Linux'un sürücüsünü kullanır
- **Ekran:** "Vulkan renderer" anahtarı kaldırıldı; bazı videoların renklerini bozuyordu

### Düzeltilenler
- **Çekirdek:** A96T3X6 kavrama sensörlü telefonlarda 1.0.0'ın açılış döngüsü ([3b4c4de95e](https://github.com/YatogamiRaito/s20fe-kernel/commit/3b4c4de95ede); [#10](https://github.com/YatogamiRaito/s20fe-oneui9/issues/10), bildiren [Talesz](https://github.com/Talesz); [çekirdek #4](https://github.com/YatogamiRaito/s20fe-kernel/pull/4), [gagzr](https://github.com/gagzr))
- **Şarj:** Ekran açıkken yavaş şarj
- **Video:** YouTube ve Facebook'taki HDR videolar bütün ekranın parlaklığını sıçratıyordu
- **Galeri:** Özel albüm çalışmıyordu
- **Hava durumu:** Hareketli karakter yerinde duruyordu
- **Bildirimler:** İndirme, uyarı ve eşitleme simgelerinin arkasında beyaz daire vardı
- **Parmak izi:** Servisi, dosyalar kaydedilmeden telefonu yeniden başlatabiliyordu
- **Always On Display:** Açıkken uygulamalar güncellemeden sonra hiç yeniden derlenmiyordu
- **Kamera:** Güzelleştirme ayarları eksikti

#### Yalnız SM-G780G
- **Kavrama sensörü:** Kapanması parlaklığı, kilit ekranını ve uygulama açılışını 2-4 saniye bekletiyordu

### Bilinenler
- **Henüz denenmedi:** TWRP ile küçük güncelleme (OrangeFox R12.0_3, SM-G780G'de geçti); bağlantısı kopan TV'de Smart View; Ses Silgisi, widget ve açılış düzeltmeleri SM-G781B'de; bu derleme A96T3X6 sensörlü bir telefonda; şarj düzeltmesi hızlı şarj aletiyle. Sonucu lütfen bildirin

## 1.0.1

_29 Aralık 2026 · çekirdek [`3b4c4de95ede`](https://github.com/YatogamiRaito/s20fe-kernel/commit/3b4c4de95ede)_

1.0.0'ın üstüne de ROM zip'inin tamamıyla kurulur; verileriniz korunur.

### 1.0.1'de yapılanlar
- **Çekirdek:** A96T3X6 kavrama sensörlü telefonlarda 1.0.0'ın açılış döngüsü düzeltildi ([3b4c4de95e](https://github.com/YatogamiRaito/s20fe-kernel/commit/3b4c4de95ede); [#10](https://github.com/YatogamiRaito/s20fe-oneui9/issues/10), bildiren [Talesz](https://github.com/Talesz); [çekirdek #4](https://github.com/YatogamiRaito/s20fe-kernel/pull/4), [gagzr](https://github.com/gagzr))
- **Recovery:** Aynı çekirdek düzeltmesi artık Skyward'da da var; 1.0.0'ın Skyward'ı o telefonlarda her açılıştan yaklaşık 21 saniye sonra yeniden başlıyordu
- **Şarj:** Ekran açıkken yavaş şarj düzeltildi

**1.0.0 ile gelenler:**

### Eklenenler
- **Güncelleme:** Raito Kernel uygulamasında küçük ROM güncellemeleri: yalnız değişen kısım iner. Bu sürümün Skyward recovery'si gerekir
- **Kamera:** Expert RAW'a hazır; uygulamanın kendisi ROM'da yok ([#8](https://github.com/YatogamiRaito/s20fe-oneui9/pull/8), [gagzr](https://github.com/gagzr))
- **Arama:** Aramalarda Canlı Altyazı
- **Oyun:** Oynarken USB Power Delivery'yi duraklatma
- **Pil:** Uyarlamalı ve En yüksek koruma, %80-95 arası sınırla
- **Wi-Fi:** Destekleyen yönlendiricilerde Target Wake Time

### Değişenler
- **Çekirdek:** Daha yeni altyapı, Linux 5.15'e kadar (9.349 upstream commit)
- **Uygulamalar:** Sistem uygulamaları derlenmiş gelir; güncellemeden sonraki ilk günler yavaş geçmez
- **One UI:** Daha akıcı bildirim paneli ve ana ekran
- **Bellek:** 8 GB bellekli telefonlar kullanılmayan uygulamaların daha fazlasını açık tutabilir
- **Root:** Daha güçlü uygulama gizleme; root yöneticisi sıradan uygulamalardan her zaman gizli
- **USB:** Realtek yongalı Ethernet bağdaştırıcıları upstream Linux'un sürücüsünü kullanır
- **Ekran:** "Vulkan renderer" anahtarı kaldırıldı; bazı videoların renklerini bozuyordu

### Düzeltilenler
- **Video:** YouTube ve Facebook'taki HDR videolar bütün ekranın parlaklığını sıçratıyordu
- **Galeri:** Özel albüm çalışmıyordu
- **Hava durumu:** Hareketli karakter yerinde duruyordu
- **Bildirimler:** İndirme, uyarı ve eşitleme simgelerinin arkasında beyaz daire vardı
- **Parmak izi:** Servisi, dosyalar kaydedilmeden telefonu yeniden başlatabiliyordu
- **Always On Display:** Açıkken uygulamalar güncellemeden sonra hiç yeniden derlenmiyordu
- **Kamera:** Güzelleştirme ayarları eksikti

#### Yalnız SM-G780G
- **Kavrama sensörü:** Kapanması parlaklığı, kilit ekranını ve uygulama açılışını 2-4 saniye bekletiyordu

#### Yalnız SM-G781B
- **Güvenli öğe:** Thales yongalı telefonlar açılıştan sonra donuyordu. Böyle bir telefonda henüz doğrulanmadı

### Bilinenler
- **Expert RAW:** 1x ile 3x arasında geçerken lensten tık sesi gelir
- **Henüz denenmedi:** Bu derleme A96T3X6 sensörlü bir telefonda, şarj düzeltmesi de hızlı şarj aletiyle. Sonucu lütfen bildirin

## 1.0.0

_28 Aralık 2026 · çekirdek [`9881966d54ad`](https://github.com/YatogamiRaito/s20fe-kernel/commit/9881966d54ad)_

> **Geri çekildi:** A96T3X6 kavrama sensörlü telefonlar sürekli yeniden başlıyor ([#10](https://github.com/YatogamiRaito/s20fe-oneui9/issues/10)). 1.0.1'i kurun.

### Eklenenler
- **Güncelleme:** Raito Kernel uygulamasında küçük ROM güncellemeleri: yalnız değişen kısım iner. Bu sürümün Skyward recovery'si gerekir
- **Kamera:** Expert RAW'a hazır; uygulamanın kendisi ROM'da yok ([#8](https://github.com/YatogamiRaito/s20fe-oneui9/pull/8), [gagzr](https://github.com/gagzr))
- **Arama:** Aramalarda Canlı Altyazı
- **Oyun:** Oynarken USB Power Delivery'yi duraklatma
- **Pil:** Uyarlamalı ve En yüksek koruma, %80-95 arası sınırla
- **Wi-Fi:** Destekleyen yönlendiricilerde Target Wake Time

### Değişenler
- **Çekirdek:** Daha yeni altyapı, Linux 5.15'e kadar (9.349 upstream commit)
- **Uygulamalar:** Sistem uygulamaları derlenmiş gelir; güncellemeden sonraki ilk günler yavaş geçmez
- **One UI:** Daha akıcı bildirim paneli ve ana ekran
- **Bellek:** 8 GB bellekli telefonlar kullanılmayan uygulamaların daha fazlasını açık tutabilir
- **Root:** Daha güçlü uygulama gizleme; root yöneticisi sıradan uygulamalardan her zaman gizli
- **USB:** Realtek yongalı Ethernet bağdaştırıcıları upstream Linux'un sürücüsünü kullanır
- **Ekran:** "Vulkan renderer" anahtarı kaldırıldı; bazı videoların renklerini bozuyordu

### Düzeltilenler
- **Video:** YouTube ve Facebook'taki HDR videolar bütün ekranın parlaklığını sıçratıyordu
- **Galeri:** Özel albüm çalışmıyordu
- **Hava durumu:** Hareketli karakter yerinde duruyordu
- **Bildirimler:** İndirme, uyarı ve eşitleme simgelerinin arkasında beyaz daire vardı
- **Parmak izi:** Servisi, dosyalar kaydedilmeden telefonu yeniden başlatabiliyordu
- **Always On Display:** Açıkken uygulamalar güncellemeden sonra hiç yeniden derlenmiyordu
- **Kamera:** Güzelleştirme ayarları eksikti

#### Yalnız SM-G780G
- **Kavrama sensörü:** Kapanması parlaklığı, kilit ekranını ve uygulama açılışını 2-4 saniye bekletiyordu

#### Yalnız SM-G781B
- **Güvenli öğe:** Thales yongalı telefonlar açılıştan sonra donuyordu. Böyle bir telefonda henüz doğrulanmadı

## 2026.12.23-2

_23 Aralık 2026 · çekirdek [`cdf3a55c5dc7`](https://github.com/YatogamiRaito/s20fe-kernel/commit/cdf3a55c5dc7)_

2026.12.23'ün küçük güncellemesi, dört model için de.

### Düzeltilenler
- **Duvar kâğıtları:** seçici her türden yalnız bir duvar kâğıdı gösteriyordu (bir resim, bir video, bir etkileşimli). Artık 44'ü de listelenir: Galaxy S20 FE,
  S24 Ultra ve S26 Ultra'dan 32, S23'ün kendisinden 12.
- **Etkileşimli duvar kâğıtları:** eklenen on tanesi oynamıyordu ve önizlemesi bozuktu.
- **Yüz tanıma:** bellek parçalandığında kamera açılamayabiliyordu (Rust Binder).
- Yüz tanımanın kullandığı korumalı kamera tamponlarındaki **çekirdek bellek sızıntısı**.

## 2026.12.23

_23 Aralık 2026 · çekirdek [`212d688391bb`](https://github.com/YatogamiRaito/s20fe-kernel/commit/212d688391bb)_

> **Root kullananlar:** çekirdek ve BakaSU uygulaması birlikte değişir. Güncellemeden sonraki ilk açılışta root modülleri kapalı kalır: BakaSU'yu bir kez
> açın, sonra telefonu yeniden başlatın.

### Eklenenler
- **SM-G7810 (Çin/Hong Kong) ve SM-G781N (Kore):** ROM, çekirdek ve Skyward bu iki 5G modelini kabul eder. Her biri kendi ses, kamera ve IPA dosyalarını
  kullanır; çekirdekte SM-G781N'in dokunmatik ekran sürücüsü vardır. Bu modelleri telefonda biz denemedik.
- **BakaSU v1.0.0** (UAPI 7): root yöneticisi ve çekirdek tarafı. Yeni Zygisk Next sürümleri bunu ister.
- S23'ün kendi duvar kâğıtlarının yanında **Galaxy S20 FE, S24 Ultra ve S26 Ultra duvar kâğıtları**, etkileşimli olanlar dahil. Varsayılan duvar kâğıdı değişmez.
- **Raito Kernel 2.4.0:** yeni tasarım; kişisel bilgileri silinmiş hâlde kaydedip paylaşabileceğiniz sorun raporu; yeni sürümleri haber veren günlük
  denetim; önceki çekirdeğe dönüş; recovery'yi Skyward ile OrangeFox arasında değiştirme.
- **Skyward ve Windows kurulum uygulaması bu sürüme eklendi**; gereken her şey tek yerde.

### Değişenler
- **Kurulum aracı artık bir uygulama:** `install.ps1` yerine `raito-kernel-uploader.exe`. İlk kurulumda adım adım yol gösterir, 17 dil bilir.
- **Üst çubuk:** saat, ağ hızı, pil ve bildirim simgeleri %15 daha büyük.
- **Daha yeni çekirdek altyapısı, Linux 5.15'e kadar:** RCU, zamanlayıcılar, kilitler, kesmeler ve sinyaller (578 upstream commit) ile blok, SCSI ve UFS
  depolama katmanları (351 upstream commit).
- **Kaldırılan uygulamalar:** Samsung'un analiz araçları (DeviceQualityAgent, DiagMonAgent, SOAgent: önceki sürümlerde gözden kaçmıştı), Knox analiz
  yükleyicisi, reklam onayı, Amazon App Manager, OMC Agent (operatör uygulaması yükleyicisi), Çocuk Modu yükleyicisi, AR Emoji ve Çıkartma Merkezi, iki test uygulaması.

### Düzeltilenler
- **Telefon yoğun depolama yükünde bir dakikaya kadar donabiliyordu**, açılışta da. Bir işlemci çekirdeği depolama kuyruğunda sonsuz döngüye giriyordu. Bu
  hata 2026.12.18 çekirdeğinde var.
- **Photo Remaster:** küçük resimler siyah çıkıyor ya da uygulama çöküyordu.
- **"Hi Bixby":** açılınca ses işlemcisi art arda çöküyor, yeniden başlarken ses kesiliyordu.
- **SM-G781B, güvenli öğe:** servisi hiç başlamıyor, onu bekleyen uygulamalar yanıt vermiyordu. 5G modellerine stok yazılımdaki güvenli öğe aracısı da eklendi.
- F2FS, zram, FUSE, ALSA, USB, HID, SCSI ve AIO'da bellek güvenliği ve veri hataları için **40 düzeltme**.
- **USB Ethernet bağdaştırıcıları ve oyun kolları:** stok çekirdeğin sürücü ayarları geri geldi.

## 2026.12.18

_18 Aralık 2026 · çekirdek [`9ec7ac88ce7a`](https://github.com/YatogamiRaito/s20fe-kernel/commit/9ec7ac88ce7a)_

### Eklenenler
- **Çekirdekte NoMount** ([maxsteeel/nomount](https://github.com/maxsteeel/nomount), güncel geliştirme dalına kadar): çekirdek
  modül dosyalarını bağlamak (mount) yerine yerlerine yönlendirir; uygulamaların bulabileceği fazladan bağlama kalmaz. Aynı
  projenin NoMount modülü (bir BakaSU metamodülü) kullanır; o modül kurulmadıkça hiçbir şey değişmez. Çekirdeğe Shiroyura
  2 numaralı PR ile getirdi. Teşekkürler!
- **Samsung Kamera 17.0** (17.0.00.43), ROM'un tabanı olan One UI 9 yazılımının kamerası (önce 16.x). Bu telefona uyarlandı:
  fotoğrafların EXIF bilgisinde S20 FE yazar, 0,5x fotoğraflar S20 FE'nin kendi kitaplıklarıyla mercek bozulması düzeltmesinden
  geçer (S23'ün motoru yalnız S23'ün GPU'sunda çalışır), hareketli fotoğraf, galeri düğmesi ve 12M / yüksek çözünürlük düğmesi
  stoktaki gibi çalışır.

### Değişenler
- **Eski kopyalar yerine One UI 9 yazılımının uygulamaları:** Game Booster 9.0 (Game Booster+ çalışıyor), Duvar kâğıtları 2.8
  ve duvar kâğıdı paketi 17, medya arama 9.0, tam Windows'a Bağlan uygulaması (önce boş bir kabuktu) ve One UI 9'un Ayarlar araması.
- **Yalnız Rust Binder:** şimdiye kadar yedek olarak tutulan C Binder sürücüsü çekirdekten çıkarıldı. Android'in süreçler arası
  iletişimi, zaten varsayılan olduğu gibi Rust Binder sürücüsüyle çalışır.

### Düzeltilenler
- **Portre modu** ön ve arka kamerada.
- **Yüz tanıma kurulumu:** yüz kaydederken kamera önizlemesi siyah kalıyordu.

## 2026.12.15

_15 Aralık 2026 · çekirdek [`83f57f4d1a94`](https://github.com/YatogamiRaito/s20fe-kernel/commit/83f57f4d1a94)_

### Eklenenler
- **Çekirdekte SuSFS 2.4.0.** BakaSU ile root'u, BakaSU bağlamalarını ve değişen dosyaları seçtiğiniz uygulamalardan
  gizleyebilir. SuSFS modülünü kurana kadar hiçbir şey değişmez ([susfs4ksu](https://gitlab.com/simonpunk/susfs4ksu)
  `gki-android12-5.10`, v2.4.0, sürüme ekli); başka SuSFS sürümleri bu çekirdekle uyuşmaz. [Neko-k8](https://github.com/Neko-k8)'in
  1 numaralı PR'ına dayanır (commit'ler Shiroyura'nın, yazarlık korundu).
- **SuSFS'in bağlandığı çekirdek bölümleri yeni Linux'a taşındı:** klasör okuma (5.8), yolla dosya bulma (5.12), program
  başlatma (5.9) ve bağlama kimlikli dosya bilgisi (`statx`, 6.8'e kadar). `#!` satırı 127 karakterden uzun programlar artık açılıyor.
- **Galaxy S20 FE 5G (SM-G781B) desteği.** İki model için tek ROM ve tek çekirdek. SM-G781B'de ROM o modelin NFC çipini (Samsung),
  ses ayarını, kamera ayarını ve IPA yazılımını kullanır; çekirdekte NFC ve güvenli öğe sürücüleri vardır. Diğer SM-G781 türleri
  (U, W, N, …) karşılaştırılmadı, kurulum betiği reddeder.
- **Performans profili** (Raito Kernel uygulaması): **Serin** (varsayılan) ya da **Agresif**; Agresif'te işlemci 42 °C'ye
  kadar tam hızda kalır, sonra kademeli düşer (2,27 GHz; 45 °C'de 1,75 GHz; 47 °C'de 1,52 GHz). Değiştirmek telefonu yeniden başlatır.
- **GPU: 750 MHz üst seviye**, stok tavanı 587 ya da 670 MHz olan çiplerde Qualcomm'un 670 MHz'inin üstünde, stok en üst gerilim
  seviyesiyle (gerilim düşürme yok). Zayıf çipler (525 MHz tavan) değişmedi.

### Değişenler
- **Isınınca daha akıcı:** 38–45 °C arasında işlemci tavanı 1,75 yerine 2,17 GHz, GPU tavanı 441 yerine 490 MHz (ağır yük
  uygulamaları: 305 yerine 400 MHz); uygulamaya özel sınırlar 38 yerine 40 °C'de başlıyor.
- **Kurulu uygulamalar için ARMv8.2:** güncellemeden sonra bir kez, telefon ekran kapalıyken şarj olurken uygulamalar işlemcinin
  özellikleri için yeniden derlenir (2026.12.13 yalnız yeni derlenen kodu geçirmişti).
- **Bulanıklık efektleri varsayılan olarak kapalı** (UN1CA Ayarları'ndan açılabilir).
- **Raito Kernel uygulaması 2.1.9:** sistem kontrolü ve sağlık denetimi kartları; model önyükleyiciden okunuyor (SM-G781B
  doğru görünür); çekirdek güncellemeleri iki modele de geliyor; 16 yeni dil; test kanalı düğmesi gizli (logoya uzun basın) ve
  onay istiyor.
- **64-bit CAS servisi:** vendor'un 32-bit servisi yerine AOSP AIDL CAS.
- **Recovery: OrangeFox yerine Skyward.** Sürüm ilk kurulum için [Skyward](https://github.com/YatogamiRaito/skyward) ile gelir (Rust ile
  yazılmış bir recovery, AGPL-3.0), fabrika ayarı dahil (Wipe → Factory reset → Keep nothing); bu sürümün çekirdeğiyle açılır, USB
  ya da Wi-Fi üzerinden sideload yapar, çalışırken EFS/IMEI, önyükleyici ve modem bölümlerini salt okunur tutar. Fabrika ayarı bu
  telefonda yeni ve bu sürümden önce bir S20 FE'de çalıştırılmadı. OrangeFox ya da TWRP kullanıyorsanız değiştirmeniz gerekmez, güncellemeler aynı şekilde çalışır.
- **Kurulum betiği:** aktarım başarısız olursa "Done" demek yerine hatayla durur; Skyward ve OrangeFox recovery'lerinde aynı şekilde çalışıyor; başta güncellemenin Odin, stok yazılım ya da Format Data gerektirmediğini yazıyor; sideload ekranındaki
  onayda "YES" yerine model adı soruluyor.

### Düzeltilenler
- **Raito Kernel uygulaması kendini güncelleyemiyordu** (2.1.2–2.1.5): indirmeden sonra kurulum başarısız oluyordu.
- **UN1CA Ayarları**, yeniden başlatma isteyen bir anahtar (Vulkan, bulanıklık, …) kullanılınca yeniden başlatmayı sormak yerine kapanıyordu.

## 2026.12.13

_13 Aralık 2026 · çekirdek [`59a10e2721a7`](https://github.com/YatogamiRaito/s20fe-kernel/commit/59a10e2721a7)_

### Değişenler
- **Root: KernelSU Next'in yerini BakaSU aldı.** [BakaSU](https://github.com/ReSukiSU/ReSukiSU) (eski adı ReSukiSU) etkin olarak
  geliştirilen bir KernelSU çatallaması; yönetici uygulaması hazır kurulu gelir. 2026.12.12'de verilen root izinleri ve kurulu
  modüller korunur; her modül BakaSU ile denenmedi, sorun çıkaranı BakaSU'dan yeniden kurun.
- **ARMv8.2:** Android'in uygulama çalışma ortamı sade ARMv8.0 yerine S20 FE işlemcisinin özellikleri (CRC32, LSE atomikleri, FP16,
  nokta çarpımı) için derliyor. Sistem çerçevesi ilk açılışta geçer; uygulamalar güncellendikçe ya da iyileştirildikçe geçer.
- **Çekirdek:** CRC32/CRC32C sağlama toplamları (f2fs, ext4, EROFS) işlemcinin CRC32 komutlarıyla hesaplanıyor (Linux 4.20'den
  taşındı); çekirdeğin C ve Rust kodu SM8250 işlemcisi için derleniyor; Rust binder LSE atomik komutlarını kullanıyor.
- **Çekirdek:** günlük tamponu 4 MiB; çekirdek günlüğü açılışın tamamını tutuyor.
- **Raito Kernel uygulaması** (eski adıyla "Kernel updates"): indirme ilerlemesi ve daha anlaşılır mesajlarla yeni görünüm, Hakkında
  sayfası ve daha güvenli çekirdek kurulumu (eski indirmeler önce silinir; recovery, uygulamanın seçtiği paketi kurduğunu denetler).
- **Kurulum ekranı ve ilk açılış sayfası** ROM'un adını ve destek adresini gösteriyor.

### Düzeltilenler
- **2026.12.12'de root çalışmıyordu:** çekirdek birlikte gelen KernelSU Next yöneticisini kabul etmiyordu, uygulamalara root verilemiyordu.

## 2026.12.12

_12 Aralık 2026 · çekirdek [`b524c89a7c9c`](https://github.com/YatogamiRaito/s20fe-kernel/commit/b524c89a7c9c)_

### Eklenenler
- **KernelSU Next ile root:** çekirdeğe gömülü, yönetici hazır kurulu, siz izin verene kadar kapalı.
- **Çekirdek güncellemeleri uygulaması:** yalnız çekirdek değişen güncellemeler tüm ROM'u kurmadan uygulamadan kurulabilir.
- **Galaxy S26'dan Now Brief ve Akıllı öneriler.**
- **Kamera:** UN1CA ayarları → Ek ayarlar → "Fotoğraflarda her zaman HDR uygula" (stok S20 FE seçeneği).
- **Kamera Asistanı:** otomatik lens geçişi kapatılabilir; telefoto lens 3x'te kalır.

### Değişenler
- **Kamera:** ön kameradaki 32 MP düğmesi yalnız 3:4'te, yani boyutu gerçekten değiştirdiği yerde görünür.
- **Çekirdek:** blok katmanının daha büyük kısmı yeni sürümlere taşındı (block, blk-mq, loop, device mapper, SCSI); seccomp ve zram güncellemeleri.
- **Kurulum:** ROM, SM-G780G dışındaki modellere kurulmayı reddediyor.

## 2026.12.09-2

_9 Aralık 2026 · çekirdek [`d4f3e5d1e72c`](https://github.com/YatogamiRaito/s20fe-kernel/commit/d4f3e5d1e72c)_

### Değişenler
- **Çekirdek:** blok katmanı, SCSI, device mapper ve UFS'in büyük kısmı yeni sürümlere taşındı; EROFS v5.15 düzeyinde.
- **6 GB modeller** stok S20 FE bellek sınırlarını kullanıyor (8 GB telefonlar değişmedi).
- **Kurulum betiği:** Windows telefonu sideload ekranında görmezse `install.ps1` neyi gördüğünü ve ne yapılacağını gösteriyor, o
  ekrandan devam edebiliyor ve kurulum bitince ekrandan kendisi çıkıyor.
- **Gece fotoğrafları** yeniden S20 FE gece işlemesini kullanıyor.

### Düzeltilenler
- **Smart View ve kablosuz DeX** gri görüntü veriyordu.
- **Samsung Notes'ta belge tarama** çöküyordu; sayfa artık kendiliğinden bulunup düzleştiriliyor.
- **Üçüncü taraf kamera uygulamalarında gece modu** (ör. Instagram) karanlıkta ön ya da arka kamerada telefonu yeniden başlatıyordu.
  Bu uygulamalar artık tek karelik gece fotoğrafı alıyor; Samsung Kamera etkilenmiyor.
- **Çekirdek:** kapanırken ender görülen çökme (modem bağlantısı artık güvenle kapatılıyor).

### Güvenlik
- **Çekirdek:** Qualcomm'un GPU sürücüsü ioctl boyut denetimi ve DSP (FastRPC) sürücüsündeki tampon çakışması düzeltmeleri.

## 2026.12.07

_7 Aralık 2026 · çekirdek [`c2478bd895f9`](https://github.com/YatogamiRaito/s20fe-kernel/commit/c2478bd895f9)_

İlk herkese açık sürüm: SM-G780G üzerinde Galaxy S23'ten One UI 9 (Android 17, güvenlik yaması 2026-10-05), kendi 4.19.325
çekirdeğiyle. Root yok.
