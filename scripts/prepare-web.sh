#!/bin/sh
# استفاده: sh scripts/prepare-web.sh www
# index.html را کنار کتابخانه‌ها و فونت در پوشه‌ی خروجی قرار می‌دهد تا برنامه بدون CDN هم کار کند
set -e
OUT="${1:-www}"
mkdir -p "$OUT/lib" "$OUT/fonts"
cp index.html "$OUT/index.html"
curl -fL -o "$OUT/lib/supabase.js"    https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.45.4/dist/umd/supabase.js
curl -fL -o "$OUT/lib/exceljs.min.js" https://cdn.jsdelivr.net/npm/exceljs@4.4.0/dist/exceljs.min.js
curl -fL -o "$OUT/fonts/Vazirmatn.woff2" "https://cdn.jsdelivr.net/npm/vazirmatn@33.0.3/fonts/webfonts/Vazirmatn%5Bwght%5D.woff2" || echo "فونت دانلود نشد؛ از فونت سیستم استفاده می‌شود"
