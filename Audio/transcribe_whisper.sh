#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "الاستخدام: $0 <ملف-الصوت> <مسار-نموذج-Whisper.pt> [رمز-اللغة=ar]" >&2
  echo "يتطلب: ffmpeg وواجهة whisper المحلية وملف نموذج موجود محلياً." >&2
  exit 2
}

[[ $# -ge 2 && $# -le 3 ]] || usage
input=$1
model_path=$2
language=${3:-ar}
[[ -f "$input" ]] || { echo "الملف الصوتي غير موجود: $input" >&2; exit 1; }
[[ -f "$model_path" ]] || { echo "مرّر مسار ملف نموذج Whisper المحلي بصيغة .pt لتجنب التنزيل التلقائي." >&2; exit 1; }
command -v ffmpeg >/dev/null || { echo "لم يُعثر على ffmpeg." >&2; exit 1; }
command -v whisper >/dev/null || { echo "لم يُعثر على whisper CLI." >&2; exit 1; }

input_dir=$(dirname -- "$input")
input_name=$(basename -- "$input")
base=${input_name%.*}
out_dir="$input_dir/${base}_transcript"
[[ ! -e "$out_dir" ]] || { echo "مجلد الناتج موجود بالفعل؛ احذفه أو غيّر اسم الملف لتجنب الكتابة فوقه: $out_dir" >&2; exit 1; }
mkdir -p -- "$out_dir"

whisper "$input" --language "$language" --task transcribe --model "$model_path" \
  --output_format all --output_dir "$out_dir"
printf 'حُفظ التفريغ والملفات الزمنية في: %s\n' "$out_dir"
