#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "الاستخدام: $0 <الصورة-الأصلية> <الصورة-الناتجة.png>" >&2
  echo "يتطلب: rembg CLI." >&2
  exit 2
fi
input=$1
output=$2
[[ -f "$input" ]] || { echo "الملف غير موجود: $input" >&2; exit 1; }
[[ ! -e "$output" ]] || { echo "ملف الناتج موجود بالفعل؛ اختر اسماً آخر: $output" >&2; exit 1; }
command -v rembg >/dev/null || { echo "لم يُعثر على rembg CLI." >&2; exit 1; }
rembg i "$input" "$output"
printf 'حُفظت الصورة ذات الخلفية الشفافة في: %s\n' "$output"
