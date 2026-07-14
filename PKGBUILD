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
install=()
source=("$pkgname-$pkgver.tar.gz")
sha256sums=('SKIP')

package() {
  local themedir="$pkgdir/usr/share/grub/themes/$pkgname"
  local srcdir="$startdir/src"

  install -d "$themedir/icons"

  install -m644 "$srcdir/theme.txt" "$themedir/"
  install -m644 "$srcdir/background.png" "$themedir/"
  install -m644 "$srcdir/logo.png" "$themedir/"
  install -m644 "$srcdir/unifont-16.pf2" "$themedir/"
  install -m644 "$srcdir/din2014_regular_18.pf2" "$themedir/"
  install -m644 "$srcdir/din2014_regular_20.pf2" "$themedir/"
  install -m644 "$srcdir/din2014_regular_23.pf2" "$themedir/"
  install -m644 "$srcdir/terminus-14.pf2" "$themedir/"
  install -m644 "$srcdir/terminus-16.pf2" "$themedir/"
  install -m644 "$srcdir/select_w.png" "$srcdir/select_c.png" "$srcdir/select_e.png" "$themedir/"
  install -m644 "$srcdir"/icons/*.png "$themedir/icons/"
  install -m755 "$startdir/install.sh" "$themedir/"
}
