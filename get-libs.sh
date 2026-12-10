#!/bin/sh
# یک بار اجرا کن (نیاز به اینترنت): کتابخانه‌ها و فونت را کنار برنامه ذخیره می‌کند
set -e
cd "$(dirname "$0")"
mkdir -p lib fonts
curl -fL -o lib/supabase.js     https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.45.4/dist/umd/supabase.js
curl -fL -o lib/exceljs.min.js  https://cdn.jsdelivr.net/npm/exceljs@4.4.0/dist/exceljs.min.js
curl -fL -o fonts/Vazirmatn.woff2 "https://cdn.jsdelivr.net/npm/vazirmatn@33.0.3/fonts/webfonts/Vazirmatn%5Bwght%5D.woff2"
echo "تمام شد. پوشه‌های lib و fonts را هم همراه index.html آپلود کن."
