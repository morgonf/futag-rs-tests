# Futag-rs-tests

Тестовый репозиторий для [futag-rs](https://github.com/morgonf/futag-rs), созданный по образцу [Futag-tests](https://github.com/thientc/Futag-tests). Исходный FUTAG разработан в ИСП РАН.

Проект проверяет генерацию и компиляцию фаззинг-обёрток без Python. Для запуска используется бинарник `futag`.

## Текущее покрытие

| Библиотека | Analysis JSON | memcpy, сгенерировано / собрано | FDP, сгенерировано / собрано | Статус |
|---|---|---|---|---|
| json-c 0.18-20240915 | Из upstream Futag-tests | 4234 / 1846 | 480 / 322 | Проверено, см. `RESULTS.md` |

Остальные библиотеки upstream пока не заявлены. Для них нужен анализ исходного кода, который futag-rs ещё не выполняет. `Builder`, `ConsumerBuilder` и `Fuzzer` находятся в плане переноса основного проекта.

## Получение инструментов

Скрипт скачивает futag-rs `v3.0.2` и toolchain FUTAG `v3.0.0`.

```bash
./get-Futag.sh
export FUTAG_BIN="$PWD/.tools/futag-bin/futag"
export FUTAG_LLVM="$PWD/.tools/futag-llvm"
```

Можно использовать уже установленные инструменты, задав `FUTAG_BIN` и `FUTAG_LLVM` вручную.

## Запуск

Для json-c используется analysis JSON из upstream. Скрипт скачивает исходник, собирает статическую библиотеку с `compile_commands.json`, адаптирует пути JSON и запускает оба backend.

```bash
./test-libs.sh
```

Число параллельных процессов задаётся через `PROCESSES`. Для memcpy по умолчанию используется `MAX_WRAPPERS=1000`, для FDP используется `MAX_WRAPPERS_FDP=10`.

Результаты генерации и компиляции записываются в `results/json-c`. Обёртки и сборочные каталоги не коммитятся.

## Запуск в Docker

Образ на Ubuntu 24.04 сам скачивает futag-rs и toolchain, собирает библиотеку и запускает оба backend. Ubuntu 22.04 не подходит из-за требований toolchain к GLIBC.

```bash
./Docker.build.sh
./Docker.run.sh
```

`Docker.run.sh` запускает smoke-проверки трёх обёрток в собранном образе.

Для проверки существующего образа `futag-build:ubuntu22` можно передать бинарник и toolchain через монтирование, не выполняя `get-Futag.sh` повторно.

## Известные проблемы

`json-c/smoke.sh` проверяет три обёртки. `json_object_new_int64` и FDP `json_parse_int64` выполняются успешно, `json_tokener_parse` показывает известную утечку результата. Подробности находятся в `KNOWN_ISSUES.md`.

## Отличия от upstream

- Вместо `build.py` используется `run.sh` с командами futag-rs.
- Python не требуется.
- Генерация и компиляция выполняются отдельно для memcpy и FDP.
- Нет запуска фаззинга и consumer contexts, потому что соответствующие модули futag-rs ещё не перенесены.

## Лицензия и атрибуция

GNU General Public License v3.0. Текст находится в `LICENSE`. Происхождение исходного Futag-tests указано в `NOTICE`.
