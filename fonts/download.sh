#!/usr/bin/env bash
# Run this once from the repo root: bash fonts/download.sh
# Downloads the exact woff2 subsets (latin) used by the site.
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Downloading JetBrains Mono…"
# weight 400
curl -sL "https://fonts.gstatic.com/s/jetbrainsmono/v18/tDbY2o-flEEny0FZhsfKu5WU4zr3E_BX0PnT8RD8yKxjOVmNpGY.woff2" \
  -o "$DIR/jbm-400.woff2"
# weight 500
curl -sL "https://fonts.gstatic.com/s/jetbrainsmono/v18/tDbY2o-flEEny0FZhsfKu5WU4zr3E_BX0PnT8RD8SKxjOVmNpGY.woff2" \
  -o "$DIR/jbm-500.woff2"
# weight 700
curl -sL "https://fonts.gstatic.com/s/jetbrainsmono/v18/tDbY2o-flEEny0FZhsfKu5WU4zr3E_BX0PnT8RD8aaxjOVmNpGY.woff2" \
  -o "$DIR/jbm-700.woff2"

echo "Downloading Inter…"
# weight 400
curl -sL "https://fonts.gstatic.com/s/inter/v13/UcCO3FwrK3iLTeHuS_fvQtMwCp50KnMw2boKoduKmMEVuLyfAZ9hiJ-Ek-_EeA.woff2" \
  -o "$DIR/inter-400.woff2"
# weight 500
curl -sL "https://fonts.gstatic.com/s/inter/v13/UcCO3FwrK3iLTeHuS_fvQtMwCp50KnMw2boKoduKmMEVuI6fAZ9hiJ-Ek-_EeA.woff2" \
  -o "$DIR/inter-500.woff2"

echo "Done. Files in $DIR/"
ls -lh "$DIR/"*.woff2
