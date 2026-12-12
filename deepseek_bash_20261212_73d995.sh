#!/bin/bash

# Значения по умолчанию
dir="${1:-.}"

# Проверка количества аргументов (не больше одного)
if [ $# -gt 1 ]; then
    echo "Ошибка: слишком много аргументов." >&2
    echo "Использование: $0 [каталог]" >&2
    exit 1
fi

# Проверка существования каталога
if [ ! -e "$dir" ]; then
    echo "Ошибка: '$dir' не существует." >&2
    exit 2
fi

# Проверка, что это именно каталог
if [ ! -d "$dir" ]; then
    echo "Ошибка: '$dir' — не каталог." >&2
    exit 3
fi

# Проверка прав на чтение
if [ ! -r "$dir" ]; then
    echo "Ошибка: нет прав на чтение каталога '$dir'." >&2
    exit 4
fi

total_lines=0
file_count=0

echo "Обработка каталога: $dir"
echo "----------------------------------------"

# Перебор файлов в каталоге
for file in "$dir"/*; do
    # Проверка: это обычный файл с расширением .txt
    if [ -f "$file" ] && [ "${file##*.}" = "txt" ]; then
        # Проверка на читаемость
        if [ ! -r "$file" ]; then
            echo "Предупреждение: нет прав на чтение '$file' — пропуск." >&2
            continue
        fi
        lines=$(wc -l < "$file")
        printf "%-40s %s строк\n" "$(basename "$file"):" "$lines"
        total_lines=$((total_lines + lines))
        file_count=$((file_count + 1))
    fi
done

echo "----------------------------------------"

# Итоги
if [ "$file_count" -eq 0 ]; then
    echo "В каталоге '$dir' не найдено .txt-файлов."
else
    echo "Обработано файлов: $file_count"
    echo "Всего строк:       $total_lines"
fi

exit 0