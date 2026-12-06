# Практическая работа №12 — Ресурсы приложения во Flutter

**Тема:** Assets, Fonts, Media, AssetBundle и FlutterGen.

Работа выполнена по заданию преподавателя: [task_12.md](https://github.com/U5er01Task/DMA-2026/blob/main/task_12.md).

## Содержание

- [Оригинальное задание преподавателя](teacher_task_12.md)
- [Теория и решения 25 заданий по пяти темам](solutions/topics.md)
- [Решения 50 смешанных заданий](solutions/mixed_50.md)
- [Исходный код демонстрационного приложения](lib/main.dart)
- [Зависимости проекта](pubspec.yaml)
- [Конфигурация FlutterGen](flutter_gen.yaml)

## Структура

```text
Task-12/
├── assets/
│   ├── animations/loading.json
│   ├── config/theme_config.json
│   ├── data/regions.json
│   ├── docs/privacy.txt
│   └── icons/app_logo.svg
├── lib/main.dart
├── solutions/topics.md
├── solutions/mixed_50.md
├── flutter_gen.yaml
└── pubspec.yaml
```

## Запуск

1. Установить Flutter SDK и проверить окружение командой `flutter doctor`.
2. Выполнить `flutter pub get`.
3. Сгенерировать ссылки на ассеты: `dart run build_runner build --delete-conflicting-outputs`.
4. Запустить: `flutter run`.

## Демонстрации

Приложение показывает загрузку SVG и Lottie, чтение JSON/TXT/бинарного ресурса через AssetBundle, резервные шрифты, табличные цифры, переключение темы и обработку ошибок изображений.

**Важно:** в репозитории лежат исходный код и учебные ресурсы. Реальный запуск на эмуляторе, измерение FPS/RAM и проверка поведения на устройствах требуют Flutter SDK и Android/iOS окружения. Такие результаты не заменяются вымышленными скриншотами или измерениями.
