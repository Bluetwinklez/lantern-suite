# Lantern Suite

**[Tek kurulumu indir / Download the setup](https://github.com/Bluetwinklez/lantern-suite/releases/latest/download/Lantern-Suite-Setup.exe)** (Windows 10/11, x64)

Dokuz Lantern programının hepsi tek dosyada:

| Program | Ne için |
|---|---|
| [Lantern Word](https://github.com/Bluetwinklez/lantern-word) | Belgeler |
| [Lantern Grid](https://github.com/Bluetwinklez/lantern-grid) | Hesap tabloları |
| [Lantern Deck](https://github.com/Bluetwinklez/lantern-deck) | Sunumlar |
| [Lantern PDF](https://github.com/Bluetwinklez/lantern-pdf) | PDF dosyaları |
| [Lantern Photo](https://github.com/Bluetwinklez/lantern-photo) | Fotoğraf düzenleme |
| [Lantern Vector](https://github.com/Bluetwinklez/lantern-vector) | Vektör çizim |
| [Lantern Design](https://github.com/Bluetwinklez/lantern-design) | Sayfa tasarımı |
| [Lantern Fig](https://github.com/Bluetwinklez/lantern-fig) | Arayüz tasarımı |
| [Lantern Film](https://github.com/Bluetwinklez/lantern-film) | Video düzenleme |

- Kurulumda hepsi seçili gelir; istemediğin programın işaretini kaldırabilirsin.
- Aynı ya da daha yeni sürümü kurulu olan program atlanır, eskisi güncellenir.
- Her program Windows'un uygulama listesinde ayrı görünür ve ayrı kaldırılır.
- Kurulum dosyası imzalı değildir; Windows SmartScreen uyarı gösterebilir. İndirdiğin dosyayı sürümdeki `SHA256SUMS.txt` ile karşılaştırabilirsin.

## English

One setup that installs all nine Lantern apps: Word, Grid, Deck, PDF, Photo, Vector, Design, Fig and Film. Clear the box of any app you don't want. Apps that are already up to date are skipped. Each app stays a separate entry in Windows' installed apps. The setup is not code-signed.

Silent install: `Lantern-Suite-Setup.exe /VERYSILENT /CURRENTUSER` (add `/COMPONENTS="word,pdf"` to choose apps). Exit code 20 means that an app could not be installed.

The setup is rebuilt when one of the apps has a new release. The scripts here are MIT OR Apache-2.0; each app's own licences and notices are in its repository.
