# Maintainer:

pkgname=kate-syntax-astro
pkgver=1.0.0
pkgrel=1
pkgdesc="Astro syntax highlighting and LSP configuration for Kate"
arch=('any')
url="https://github.com/WATERMELOUN3/astro-syntax-kate"
license=('MIT')
depends=('syntax-highlighting')
optdepends=(
    'astrojs-language-server: Astro LSP support'
    'kate: KDE text editor'
)
source=("$pkgname-$pkgver.tar.gz::https://github.com/WATERMELOUN3/astro-syntax-kate/archive/refs/tags/v$pkgver.tar.gz")
sha256sums=('SKIP')

package() {
    install -Dm644 "$srcdir/astro-syntax-kate-$pkgver/astro.xml" \
        "$pkgdir/usr/share/org.kde.syntax-highlighting/syntax/astro.xml"
    install -Dm644 "$srcdir/astro-syntax-kate-$pkgver/LICENSE" \
        "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}
