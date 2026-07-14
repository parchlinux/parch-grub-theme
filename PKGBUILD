# Maintainer: Parch Linux Team

pkgname=parch-grub-theme
pkgver=1.0.0
pkgrel=1
pkgdesc="A GRUB theme for Parch Linux with an aurora background and brand color palette"
arch=('any')
url="https://github.com/parchlinux/parch-grub-theme"
license=('BSD')
depends=('grub')
makedepends=()
install="$pkgname.install"
source=("$pkgname-$pkgver.tar.gz::https://github.com/parchlinux/parch-grub-theme/archive/refs/tags/v$pkgver.tar.gz")
sha256sums=('SKIP')

package() {
  cd "$srcdir/$pkgname-$pkgver"

  local themedir="$pkgdir/usr/share/grub/themes/$pkgname"

  install -d "$themedir/icons"

  install -m644 src/theme.txt "$themedir/"
  install -m644 src/background.png "$themedir/"
  install -m644 src/logo.png "$themedir/"
  install -m644 src/unifont-16.pf2 "$themedir/"
  install -m644 src/din2014_regular_18.pf2 "$themedir/"
  install -m644 src/din2014_regular_20.pf2 "$themedir/"
  install -m644 src/din2014_regular_23.pf2 "$themedir/"
  install -m644 src/terminus-14.pf2 "$themedir/"
  install -m644 src/terminus-16.pf2 "$themedir/"
  install -m644 src/select_w.png src/select_c.png src/select_e.png "$themedir/"
  install -m644 src/icons/*.png "$themedir/icons/"
  install -m755 install.sh "$themedir/"
}
