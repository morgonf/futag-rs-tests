# Результаты проверки futag-rs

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

## Builder и дополнительные библиотеки

Текущий futag-rs собран из исходников и проверен отдельно от релиза `v3.0.2`.

Для json-c Builder завершил все пять шагов с кодом 0 и создал analysis JSON с 279 функциями и 58 compiled files. Ограниченный сценарий из `verification/fixtures/api-targets.json` дал 3 memcpy-обёртки и 2 FDP-обёртки, все собраны без ошибок. Smoke повторил коды 0, 77 и 0.

Для libarchive Builder завершил все шаги с кодом 0 и создал analysis JSON. Обёртка `archive_entry_set_pathname` собрана и запущена с `detect_leaks=0`, код 0. Ограничение этой обёртки описано в `KNOWN_ISSUES.md`.

## Границы проверки

Проверены сборка и анализ библиотек, генерация, компиляция и отдельные запуски. Полный upstream-набор библиотек не заявлен. Длительные фаззинг-кампании не выполнялись.

Сводки находятся в `results/json-c/summary.tsv` и `results/libarchive/summary.tsv`. JSON-отчёты генерации и компиляции находятся в тех же каталогах. Сгенерированные обёртки и toolchain не коммитятся.
