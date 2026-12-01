#!/usr/bin/env bash

# Contrato offline del empaquetado de ravn-home-niri: la fuente es el archive
# del último tag estable vN.N (una sola entrada) y el sha fijado en el
# PKGBUILD es el mismo que declara el .SRCINFO. Si alguien toca uno de los
# dos sin el otro, la suite muere antes del run.

set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly SCRIPT_DIR
PACKAGE_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
readonly PACKAGE_DIR

die() {
  printf 'FAIL: %s\n' "$1" >&2
  exit 1
}

readonly PKGBUILD="$PACKAGE_DIR/PKGBUILD"
readonly SRCINFO="$PACKAGE_DIR/.SRCINFO"

test_source_is_tag_archive() {
  grep -qF 'source=("${pkgname}-${pkgver}.tar.gz::${url}/archive/refs/tags/v${pkgver}.tar.gz")' "$PKGBUILD" \
    || die "el PKGBUILD no ancla la fuente al archive del tag vN.N"
  grep -qF "url='https://github.com/robert-flo/ravn-home-niri'" "$PKGBUILD" \
    || die "el PKGBUILD no apunta a la fuente robert-flo/ravn-home-niri"
  grep -qF "pkgver=0.1.0" "$PKGBUILD" || die "el pkgver fijado no es el del último tag (v0.1.0)"
}

test_shas_agree_between_pkgbuild_and_srcinfo() {
  local pinned declared
  pinned="$(grep -oE '[0-9a-f]{64}' "$PKGBUILD" | head -n 1)"
  [[ -n $pinned ]] || die "el PKGBUILD no tiene un sha256 de 64 hex"
  declared="$(awk '/^\tsha256sums = /{print $3; exit}' "$SRCINFO")"
  [[ $declared == "$pinned" ]] || die "el sha del .SRCINFO ($declared) difiere del fijado en el PKGBUILD ($pinned)"
  if grep -qF 'SKIP' "$PKGBUILD"; then
    die "el PKGBUILD volvió a sha256sums=('SKIP')"
  fi
}

main() {
  test_source_is_tag_archive
  test_shas_agree_between_pkgbuild_and_srcinfo
  printf 'PASS: contrato de empaquetado\n'
}

main "$@"
