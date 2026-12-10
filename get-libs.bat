@echo off
REM یک بار اجرا کن (نیاز به اینترنت): کتابخانه‌ها و فونت را کنار برنامه ذخیره می‌کند
cd /d "%~dp0"
if not exist lib mkdir lib
if not exist fonts mkdir fonts
powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.45.4/dist/umd/supabase.js' -OutFile 'lib\supabase.js'"
powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://cdn.jsdelivr.net/npm/exceljs@4.4.0/dist/exceljs.min.js' -OutFile 'lib\exceljs.min.js'"
powershell -NoProfile -Command "Invoke-WebRequest -Uri 'https://cdn.jsdelivr.net/npm/vazirmatn@33.0.3/fonts/webfonts/Vazirmatn%%5Bwght%%5D.woff2' -OutFile 'fonts\Vazirmatn.woff2'"
echo Done. Upload the lib and fonts folders together with index.html.
pause
