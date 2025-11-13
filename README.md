# Test Shop

Мини‑демо магазина на Flutter (Clean Architecture).

Возможности:
- Каталог с поиском и детальным экраном
- Избранное (локальное хранение)
- Кошик с подсчётом суммы и изменением количества
- Встроенный веб‑браузер (Google)
- Настройки темы (System/Light/Dark)
- Локализация (uk, en)

Быстрый старт:
```powershell
flutter pub get
flutter run
```

Локализация:
- Файлы переводов: `lib/l10n/*.arb`
- Использование в коде: `S.of(context).<key>`

Иконка приложения:
- Исходник SVG: `assets/icon/app_icon.svg`
- Сгенерировать иконки (после добавления `assets/icon/app_icon.png` 1024x1024):
```powershell
dart run flutter_launcher_icons
```

Структура:
```
lib/
  app/
  core/
  features/
    catalog/
    favorites/
    cart/
    settings/
    web_browser/
assets/
  data/products.json
```
