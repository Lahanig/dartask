# Maintainer: Kaibi <40522793+Lahanig@users.noreply.github.com>
pkgname=dartask
pkgver=0.5.0
pkgrel=1
pkgdesc="Minimalist command-line todo manager with interactive shell and JSON persistence, powered by Dart"
arch=('x86_64' 'aarch64')
url="https://github.com/Lahanig/dartask"
license=('GPL-3.0-or-later')
depends=('glibc')
makedepends=('dart' 'git')
options=('!strip')
source=("$pkgname-$pkgver::git+$url.git#tag=v$pkgver")
sha256sums=('SKIP')

prepare() {
  cd "$pkgname-$pkgver"
  dart pub get
}

build() {
  cd "$pkgname-$pkgver"
  dart pub get --offline
  mkdir -p build
  dart compile exe -DVERSION="$pkgver" bin/dartask.dart -o build/dt
}

check() {
  cd "$pkgname-$pkgver"
  dart test
}

package() {
  cd "$pkgname-$pkgver"
  install -Dm755 build/dt "$pkgdir/usr/bin/dt"
  install -Dm644 LICENSE "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
  install -Dm644 README.md "$pkgdir/usr/share/doc/$pkgname/README.md"
}
