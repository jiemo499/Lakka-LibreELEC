PKG_NAME="fbalpha2019"
PKG_VERSION="placeholder"
PKG_LICENSE="GPL"
PKG_SITE="https://github.com/libretro/beetle-finalarcade2019"
PKG_URL="$(PKG_SITE).git"
PKG_GIT_CLONE_BRANCH="master"
PKG_DEPENDS_TARGET="toolchain"
PKG_SECTION="libretro"
PKG_SHORTDESC="Final Burn Alpha 2019 (final version) libretro core"

PKG_MAKEFILE="makefile.libretro"
PKG_TARGET="fbalpha2019_libretro.so"
PKG_LIBRETRO_CORE="yes"

make_target() {
  make -f $(PKG_MAKEFILE) \
    platform=unix \
    CC="$(TARGET_CC)" \
    CXX="$(TARGET_CXX)" \
    AR="$(TARGET_AR)" \
    STRIP="$(TARGET_STRIP)" \
    EXTRA_CFLAGS="$(TARGET_CFLAGS) -O2 -ffast-math" \
    EXTRA_LDFLAGS="$(TARGET_LDFLAGS)"
}

makeinstall_target() {
  mkdir -p $(INSTALL)/usr/lib/libretro
  cp $(PKG_TARGET) $(INSTALL)/usr/lib/libretro/
  
  mkdir -p $(INSTALL)/usr/share/libretro-database/fbalpha2019
  cp -r dats/* $(INSTALL)/usr/share/libretro-database/fbalpha2019/
}
