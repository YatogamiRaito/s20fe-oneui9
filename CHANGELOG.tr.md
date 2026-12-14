# Sürüm geçmişi

Galaxy S20 FE için Raito ROM'un bütün sürümleri, en yenisi üstte. İndirmeler ve sağlama toplamları [Releases](../../releases) sayfasında.
Önceki herhangi bir sürümden güncellemek verilerinizi korur: [Güncelleme](README.tr.md#bu-rom-zaten-kurulu-mu-güncelleme).
ROM'un stok yazılımı neden değiştirdiği: [CHANGES.md](CHANGES.md) (İngilizce). English: [CHANGELOG.md](CHANGELOG.md).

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
