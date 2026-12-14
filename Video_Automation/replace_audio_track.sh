#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 3 ]]; then
  echo "الاستخدام: $0 <video.mp4> <voiceover.wav> <output.mp4>" >&2
  echo "يستبدل الصوت الأصلي بالتعليق الصوتي، ويقصر الناتج على أقصر مسار." >&2
  exit 2
fi
video=$1
audio=$2
output=$3
[[ -f "$video" ]] || { echo "ملف الفيديو غير موجود: $video" >&2; exit 1; }
[[ -f "$audio" ]] || { echo "ملف التعليق الصوتي غير موجود: $audio" >&2; exit 1; }
[[ ! -e "$output" ]] || { echo "ملف الناتج موجود بالفعل؛ اختر اسماً آخر: $output" >&2; exit 1; }
command -v ffmpeg >/dev/null || { echo "لم يُعثر على ffmpeg." >&2; exit 1; }
ffmpeg -nostdin -hide_banner -y -i "$video" -i "$audio" \
  -map 0:v:0 -map 1:a:0 -c:v copy -c:a aac -b:a 192k -shortest \
  -map_metadata -1 "$output"
printf 'حُفظ الفيديو بعد استبدال الصوت: %s\n' "$output"
