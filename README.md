# Lantern Office

**[Tek kurulumu indir / Download the setup](https://github.com/Bluetwinklez/lantern-office/releases/latest/download/Lantern-Office-Setup.exe)** (Windows 10/11, x64)

Ofis programlarının hepsi tek dosyada:

| Program | Ne için |
|---|---|
| [Lantern Word](https://github.com/Bluetwinklez/lantern-word) | Belgeler |
| [Lantern Grid](https://github.com/Bluetwinklez/lantern-grid) | Hesap tabloları |
| [Lantern Deck](https://github.com/Bluetwinklez/lantern-deck) | Sunumlar |
| [Lantern PDF](https://github.com/Bluetwinklez/lantern-pdf) | PDF dosyaları |

- Kurulumda istemediğin programın işaretini kaldırabilirsin.
- Aynı ya da daha yeni sürümü kurulu olan program atlanır, eskisi güncellenir.
- Her program Windows'un uygulama listesinde ayrı görünür ve ayrı kaldırılır.
- Kurulum dosyası imzalı değildir; Windows SmartScreen uyarı gösterebilir. İndirdiğin dosyayı sürümdeki `SHA256SUMS.txt` ile karşılaştırabilirsin.

## English

One setup that installs Lantern Word, Grid, Deck and PDF. Clear the box of any app you don't want. Apps that are already up to date are skipped. Each app stays a separate entry in Windows' installed apps. The setup is not code-signed.

Silent install: `Lantern-Office-Setup.exe /VERYSILENT /CURRENTUSER` (add `/COMPONENTS="word,pdf"` to choose apps). Exit code 20 means that an app could not be installed.

The setup is rebuilt when one of the four apps has a new release. The scripts here are MIT OR Apache-2.0; each app's own licences and notices are in its repository.
