#!/bin/bash
set -eu
cd "$(dirname "$0")"
echo 'Вставь ссылку на публичную папку media вида https://github.com/USER/REPO/tree/main/media и нажми Enter'
IFS= read -r url
pattern='^https://github\.com/([a-zA-Z0-9_.-]+/[a-zA-Z0-9_.-]+)/tree/([a-zA-Z0-9_./%-]+)/media/?$'
if [[ ! "${url%%\?*}" =~ $pattern ]]; then
  echo 'Не удалось распознать адрес. Открой папку media на GitHub и скопируй адрес из браузера.'
  exit 1
fi
base="https://raw.githubusercontent.com/${BASH_REMATCH[1]}/${BASH_REMATCH[2]}"
sed "s|](media/|]($base/media/|g; s|](config/|]($base/config/|g" General-Description.md > CurseForge-Ready.md
if command -v pbcopy >/dev/null; then
  pbcopy < CurseForge-Ready.md
  echo 'Описание скопировано. В CurseForge выбери General Description → Markdown и нажми ⌘V.'
fi
echo 'Готовый файл — CurseForge-Ready.md. Проверь картинки в предпросмотре перед публикацией.'
