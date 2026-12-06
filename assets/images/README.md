# Density-aware изображения

В репозитории уже добавлен тестовый рисунок `demo.png` в трёх вариантах:

- `demo.png` — 100×100 px (1.0x)
- `2.0x/demo.png` — 200×200 px
- `3.0x/demo.png` — 300×300 px

Используйте один и тот же путь `assets/images/demo.png` через AssetImage или Image.asset: Flutter выберет вариант плотности автоматически. В приложении дополнительно показан `cacheWidth` и errorBuilder.
