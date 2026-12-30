#!/usr/bin/env bash
# Sube el ISO de CASASRec a Internet Archive (archive.org), alojamiento público gratuito.
#
# Requisitos:
#   1. Cuenta gratuita en https://archive.org/
#   2. CLI de Internet Archive:  python3 -m pip install --user internetarchive
#   3. Sesión iniciada:           ia configure   (o variables IA_ACCESS_KEY / IA_SECRET_KEY)
#
# Uso:
#   ./subir_iso_internet_archive.sh
#   ITEM=mi-identificador-alternativo ./subir_iso_internet_archive.sh
#
# Si el identificador ya está ocupado, cambia ITEM y actualiza las dos URL de descarga
# en web/index.html (sección #descarga).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ISO="${ISO:-$ROOT/dist/CASASRec_by_CompetenciaDigital_v1.0_x64.iso}"
SHA_EXPECT="c9c18b5f4e251e8f6ccfdbf3b0067777ecdb4d872f27ead0db3b36040f99eb01"
ITEM="${ITEM:-casasrec-by-competencia-digital-v1-0}"

if [ ! -f "$ISO" ]; then
  echo "ERROR: no existe el ISO: $ISO" >&2
  exit 1
fi

echo "Verificando SHA-256 del ISO..."
ACTUAL="$(sha256sum "$ISO" | awk '{print $1}')"
if [ "$ACTUAL" != "$SHA_EXPECT" ]; then
  echo "ERROR: SHA-256 no coincide." >&2
  echo "  esperado: $SHA_EXPECT" >&2
  echo "  actual:   $ACTUAL" >&2
  exit 1
fi
echo "SHA-256 OK: $ACTUAL"

if ! command -v ia >/dev/null 2>&1; then
  echo "ERROR: falta el CLI 'ia' de Internet Archive." >&2
  echo "Instálalo con: python3 -m pip install --user internetarchive" >&2
  echo "Después ejecuta: ia configure" >&2
  exit 1
fi

echo "Subiendo $(basename "$ISO") ($(stat -c '%s' "$ISO") bytes) al elemento '$ITEM'..."
echo "Puede tardar bastante según la velocidad de subida. Usa screen/tmux si es necesario."

ia upload "$ITEM" "$ISO" \
  --metadata="title:CASASRec by Competencia Digital v1.0" \
  --metadata="creator:David Casas M. - Competencia Digital" \
  --metadata="mediatype:software" \
  --metadata="description:Distribucion WinPE 11 x64 de recuperacion, diagnostico y mantenimiento creada por David Casas M. Incluye OpenCode 2.7.0, Dism++, NirSoft/NirLauncher, balenaEtcher, Ventoy, iVentoy, MiniTool Partition Wizard Free, System Informer, BleachBit, WinDirStat y KeePass. Descarga gratuita. Sin garantia; uso bajo responsabilidad del usuario." \
  --metadata="subject:WinPE; recuperacion; diagnostico; mantenimiento; OpenCode; Dism++; NirSoft; balenaEtcher; Ventoy; iVentoy" \
  --metadata="rights:Distribucion gratuita y sin garantia. Cada herramienta conserva su propia licencia."

echo
echo "Subida finalizada. Comprueba estos enlaces:"
echo "  Ficha:    https://archive.org/details/$ITEM"
echo "  Descarga: https://archive.org/download/$ITEM/$(basename "$ISO")"
