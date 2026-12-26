# Slider

PowerPoint dosyalarını tarayıcıda açıp düzenleyen, tek HTML dosyalık bir araç. Kurulum istemez.

**Aç:** https://slider-pptx.vercel.app

## Neler yapar

- `.pptx`, PDF ve görsel açar, sonucu yine `.pptx` olarak indirir
- Metin, resim, tablo, şekil, renk ve arka planı düzenler
- İmzayı elle çizer ya da adını sekiz el yazısı stilinden biriyle yazar, imza ve doldurulacak alan ekler
- Sunumları birleştirir, slaytları sıralar, dosyayı sıkıştırır
- PDF, PNG, JPG ve düz metne çevirir
- Sekiz hazır formla gelir: toplantı tutanağı, teklif, izin talebi, proje onayı, etkinlik katılımı, geri bildirim, masraf, teslim tutanağı

Kısayolların listesi için uygulamada `?` tuşuna bas.

## Gizlilik

Açtığın dosya bilgisayarından çıkmaz, sunucuya yüklenmez. Son çalışman bu tarayıcıda taslak olarak saklanır. Uygulama açılırken JSZip ve yazı tipi, PDF açarken pdf.js internetten yüklenir.

## Bilinen sınırlar

- Animasyonlar ve geçişler ekranda oynamaz
- SmartArt ve gömülü nesneler düzenlenemez, dosyada olduğu gibi korunur
- Eklenen imza bir görseldir, nitelikli elektronik imza yerine geçmez
- PDF’teki yazılar düzenlenebilir gelir. Taranmış sayfalar resim olarak kalır, karmaşık çizimler arka planda durur
- İndirilen dosyalar LibreOffice ile denendi, Microsoft PowerPoint ile henüz denenmedi

## Fontlar

İmza stillerinde Whisper, Allura, Square Peg, Sacramento, Great Vibes, Licorice, Marck Script ve Kaushan Script kullanılır. Hepsi SIL Open Font License ile dağıtılır, metinleri `licenses/` klasöründe.

## Geliştirme

| Dosya | İçinde ne var |
| --- | --- |
| `src/head.html` | Sayfa iskeleti ve stiller |
| `src/engine.js` | `.pptx` okuma, çizme ve kaydetme |
| `src/pdfin.js` | PDF sayfalarını düzenlenebilir metin, resim ve kutulara ayırma |
| `src/ui.js` | Arayüz ve araçlar |

Değişiklikten sonra `./build.sh` çalıştır, `index.html` yeniden oluşur.
