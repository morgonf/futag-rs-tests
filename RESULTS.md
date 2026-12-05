# Результаты проверки json-c

Проверка выполнена 05.12.2026 в `futag-build:ubuntu22` с futag-rs `v3.0.2` и FUTAG toolchain `v3.0.0`. В тот же день сводка повторена в чистом образе `futag-rs-tests:latest`, результаты совпали.

## Входные данные

- json-c `0.18-20240915`.
- Analysis JSON из `thientc/Futag-tests`.
- 279 функций, из них 237 с `fuzz_it`.
- 25 record, 4 enum, 18 typedef, 58 compiled files.
- Статическая библиотека собрана из исходников тем же toolchain.

## Генерация и компиляция

| Backend | Сгенерировано | Собрано | Не собрано |
|---|---:|---:|---:|
| memcpy | 4234 | 1846 | 2388 |
| FDP | 480 | 322 | 158 |

Ошибки компиляции не скрываются. Они относятся преимущественно к генерации аргументов и типов, а не к сборке самой json-c.

### Ошибки memcpy

| Категория | Число |
|---|---:|
| `use of undeclared identifier` | 1034 |
| `no matching function for call` | 783 |
| `ISO C++ forbids forward references to enum types` | 395 |
| `use of undeclared identifier ... did you mean ...` | 148 |
| `cannot initialize a variable` | 27 |
| `file not found` | 1 |

### Ошибки FDP

Встречаются такие частые причины. `json_object_from_file` 40, `json_tokener_parse` 26, forward references to enum 26, `make_array` 16, `s__pb` 15, `json_object_object_get_ex` 10, `test_json_patch_op` 8, `my_custom_serializer` 5.

## Запуск обёрток

| Проверка | Результат |
|---|---|
| memcpy `json_object_new_int64` | Код 0 |
| memcpy `json_tokener_parse` | LeakSanitizer, 802 байта в 5 аллокациях, код 77 |
| FDP `json_parse_int64` | Код 0 |

Утечка `json_tokener_parse` относится к дефекту обёртки и описана в `KNOWN_ISSUES.md`.

## Границы проверки

Проверены генерация, компиляция и отдельные запуски. Фаззинг-кампания, coverage, consumer contexts и остальные библиотеки upstream не выполнялись. Для них futag-rs ещё нужны `Builder`, `ConsumerBuilder` и `Fuzzer`.

Сводка находится в `results/json-c/summary.tsv`, JSON-отчёты генерации и компиляции находятся в том же каталоге. Сгенерированные обёртки и toolchain не коммитятся.
