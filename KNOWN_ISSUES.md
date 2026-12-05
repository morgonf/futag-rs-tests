# Известные проблемы

Документ создан 05.12.2026.

## Утечка результата `json_tokener_parse`

Фрагмент получен из `verification/fixtures/json_tokener_parse.1.cpp`. Обёртка вызывает функцию и отбрасывает результат.

```cpp
json_tokener_parse(str_str);
```

Возвращённый `json_object` не передаётся в `json_object_put`. Входная строка при этом освобождается корректно.

Smoke-проверка с `{"a":1}` завершилась `LeakSanitizer`. Обнаружено 802 байта в 5 аллокациях. Код завершения 77. Это дефект обёртки, а не подтверждённый дефект json-c.

Воспроизведение выполняется через `json-c/smoke.sh`. Журнал находится в `results/json-c/smoke-tokener-parse.log`, исходник обёртки находится в `.futag-fuzz-drivers-memcpy/json_tokener_parse/json_tokener_parse.1/json_tokener_parse.1.cpp`.

`json_object_new_int64` на том же входе выполняется с кодом 0. Поэтому общая линковка и запуск memcpy-обёрток работают.

## Утечка `archive_entry_set_pathname`

Обёртка libarchive не освобождает созданный `archive_entry`. Запуск без отключения leak detection завершается LeakSanitizer. Это дефект обёртки, а не подтверждённый дефект libarchive.

Smoke-запуск использует `ASAN_OPTIONS=detect_leaks=0`, чтобы проверить остальное поведение обёртки. Освобождение через `archive_entry_free` требуется добавить отдельным исправлением генератора.
