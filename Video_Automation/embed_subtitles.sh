#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 3 ]]; then
  echo "الاستخدام: $0 <video.mp4> <captions.srt> <output.mp4>" >&2
  echo "يتطلب: ffmpeg مبنيّاً مع دعم mov_text." >&2
  exit 2
fi
video=$1
subs=$2
output=$3
[[ -f "$video" ]] || { echo "ملف الفيديو غير موجود: $video" >&2; exit 1; }
[[ -f "$subs" ]] || { echo "ملف الترجمة غير موجود: $subs" >&2; exit 1; }
[[ ! -e "$output" ]] || { echo "ملف الناتج موجود بالفعل؛ اختر اسماً آخر: $output" >&2; exit 1; }
command -v ffmpeg >/dev/null || { echo "لم يُعثر على ffmpeg." >&2; exit 1; }
ffmpeg -nostdin -hide_banner -y -i "$video" -i "$subs" \
  -map 0:v:0 -map '0:a?' -map 1:0 \
  -c:v copy -c:a copy -c:s mov_text -map_metadata -1 \
  -metadata:s:s:0 language=ara "$output"
printf 'حُفظ الفيديو مع مسار ترجمة اختياري قابل للتشغيل في المشغل: %s\n' "$output"
