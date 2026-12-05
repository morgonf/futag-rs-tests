# Futag-rs-tests

Тестовый репозиторий для [futag-rs](https://github.com/morgonf/futag-rs), созданный по образцу [Futag-tests](https://github.com/thientc/Futag-tests). Исходный FUTAG разработан в ИСП РАН.

Проект проверяет сборку библиотек, анализ через C++ Clang, генерацию и компиляцию фаззинг-обёрток и их запуск без Python. Текущая версия тестового набора `1.0.0`.

## Покрытие

| Библиотека | Analysis JSON | memcpy, сгенерировано / собрано | FDP, сгенерировано / собрано | Статус |
|---|---|---|---|---|
| json-c 0.18-20240915 | Builder futag-rs | 3 / 3 в ограниченном сценарии | 2 / 2 в ограниченном сценарии | Проверено, включая smoke |
| libarchive 3.7.7 | Builder futag-rs | 1 / 1 | Не применяется | Проверено, включая smoke |

Базовый полный прогон json-c дал 4234 / 1846 для memcpy и 480 / 322 для FDP. Он сохранён в `RESULTS.md` вместе с анализом ошибок компиляции.

Проверяются два независимых пути. `BUILD_ANALYSIS=0` использует готовый upstream analysis JSON для json-c. `BUILD_ANALYSIS=1` сначала собирает библиотеку и создаёт analysis JSON через Builder futag-rs. Для libarchive analysis всегда создаётся через Builder.

## Получение инструментов

По умолчанию скрипт скачивает futag-rs `v3.1.0` и toolchain FUTAG `v3.0.0`.

```bash
./get-Futag.sh
export FUTAG_BIN="$PWD/.tools/futag-bin/futag"
export FUTAG_LLVM="$PWD/.tools/futag-llvm"
```

Для проверки локального `futag-rs` из исходников задайте `FUTAG_RS_SOURCE`. Cargo можно указать через `CARGO`.

```bash
CARGO="$HOME/.cargo/bin/cargo" FUTAG_RS_SOURCE=/path/to/futag-rs ./get-Futag.sh
export FUTAG_BIN="$PWD/.tools/futag-bin/futag"
export FUTAG_LLVM="$PWD/.tools/futag-llvm"
```

Готовый бинарник можно передать через `FUTAG_RS_BINARY`. Уже установленные инструменты задаются через `FUTAG_BIN` и `FUTAG_LLVM`.

## Запуск

Все библиотеки запускаются одной командой.

```bash
./test-libs.sh
```

Можно ограничить набор и изменить режим анализа.

```bash
LIBS=json-c BUILD_ANALYSIS=1 ./test-libs.sh
LIBS=libarchive BUILD_ANALYSIS=1 ./test-libs.sh
LIBS=json-c BUILD_ANALYSIS=0 ./test-libs.sh
```

`FROM_LIST` ограничивает функции для генерации. Пример находится в `verification/fixtures/api-targets.json`.

```bash
LIBS=json-c BUILD_ANALYSIS=1 FROM_LIST=verification/fixtures/api-targets.json MAX_WRAPPERS=1 MAX_WRAPPERS_FDP=1 ./test-libs.sh
```

Число параллельных процессов задаётся через `PROCESSES`. Для memcpy по умолчанию используется `MAX_WRAPPERS=1000`, для FDP используется `MAX_WRAPPERS_FDP=10`. Результаты генерации и компиляции записываются в `results`. Обёртки и сборочные каталоги не коммитятся.

## Запуск в Docker

Образ на Ubuntu 24.04 получает futag-rs и toolchain, собирает библиотеки и запускает backend. Ubuntu 22.04 не подходит из-за требований toolchain к GLIBC.

```bash
./Docker.build.sh
./Docker.run.sh
```

`Docker.run.sh` запускает smoke-проверки json-c и libarchive. Для локального futag-rs используется тот же `FUTAG_RS_SOURCE`.

```bash
CARGO="$HOME/.cargo/bin/cargo" FUTAG_RS_SOURCE=/path/to/futag-rs ./Docker.build.sh \
    --build-arg BUILD_ANALYSIS=1 \
    --build-arg FROM_LIST=verification/fixtures/api-targets.json \
    --build-arg MAX_WRAPPERS=1 \
    --build-arg MAX_WRAPPERS_FDP=1
```

По умолчанию `LIBS` содержит `json-c libarchive`, а `BUILD_ANALYSIS` равен `1`.

## Известные проблемы

`json-c/smoke.sh` проверяет три обёртки. `json_object_new_int64` и FDP `json_parse_int64` выполняются успешно, `json_tokener_parse` показывает известную утечку результата. `libarchive/smoke.sh` запускает `archive_entry_set_pathname` с отключённым leak detection, поскольку исходная обёртка не освобождает объект. Подробности находятся в `KNOWN_ISSUES.md`.

## Отличия от upstream

- Вместо `build.py` используются команды futag-rs.
- Python не требуется.
- Analysis JSON создаётся через Builder, а не только загружается из fixtures.
- Поддержаны memcpy, FDP, consumer contexts, Natch, fuzzing, coverage, SVRES и GDB.
- Ошибки компиляции сохраняются и не скрываются.

## Лицензия и атрибуция

GNU General Public License v3.0. Текст находится в `LICENSE`. Происхождение исходного Futag-tests указано в `NOTICE`.
