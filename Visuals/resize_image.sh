#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "الاستخدام: $0 <الصورة-الأصلية> <الصورة-الناتجة>" >&2
  echo "يتطلب: ffmpeg." >&2
  exit 2
fi
input=$1
output=$2
[[ -f "$input" ]] || { echo "الملف غير موجود: $input" >&2; exit 1; }
[[ ! -e "$output" ]] || { echo "ملف الناتج موجود بالفعل؛ اختر اسماً آخر: $output" >&2; exit 1; }
command -v ffmpeg >/dev/null || { echo "لم يُعثر على ffmpeg." >&2; exit 1; }
ffmpeg -nostdin -hide_banner -y -i "$input" -frames:v 1 \
  -vf 'scale=1920:1920:force_original_aspect_ratio=decrease' \
  -map_metadata -1 "$output"
printf 'حُفظت الصورة بعد التحجيم وإزالة البيانات الوصفية في: %s\n' "$output"
