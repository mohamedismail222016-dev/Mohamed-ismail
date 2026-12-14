#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "الاستخدام: $0 <input-video> <output.mp4>" >&2
  echo "يقصّ مركز الصورة لتعبئة إطار عمودي 1080×1920." >&2
  exit 2
fi
input=$1
output=$2
[[ -f "$input" ]] || { echo "ملف الفيديو غير موجود: $input" >&2; exit 1; }
[[ ! -e "$output" ]] || { echo "ملف الناتج موجود بالفعل؛ اختر اسماً آخر: $output" >&2; exit 1; }
command -v ffmpeg >/dev/null || { echo "لم يُعثر على ffmpeg." >&2; exit 1; }
ffmpeg -nostdin -hide_banner -y -i "$input" \
  -vf 'scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920' \
  -c:v libx264 -preset medium -crf 20 -c:a aac -b:a 160k -map_metadata -1 -movflags +faststart "$output"
printf 'حُفظ الفيديو العمودي: %s\n' "$output"
