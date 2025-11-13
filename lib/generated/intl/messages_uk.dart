// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a uk locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'uk';

  static String m0(amount) => "Всього: ${amount}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "addedToCart": MessageLookupByLibrary.simpleMessage("Додано до кошика"),
    "appTitle": MessageLookupByLibrary.simpleMessage("Тестовий магазин"),
    "browserTitle": MessageLookupByLibrary.simpleMessage("Google"),
    "cartEmpty": MessageLookupByLibrary.simpleMessage("Кошик порожній"),
    "cartTitle": MessageLookupByLibrary.simpleMessage("Кошик"),
    "catalogTitle": MessageLookupByLibrary.simpleMessage("Каталог"),
    "favoritesEmpty": MessageLookupByLibrary.simpleMessage("Поки порожньо"),
    "favoritesTitle": MessageLookupByLibrary.simpleMessage("Вибране"),
    "openBrowser": MessageLookupByLibrary.simpleMessage("Відкрити браузер"),
    "productDetailsTitle": MessageLookupByLibrary.simpleMessage(
      "Деталі товару",
    ),
    "retry": MessageLookupByLibrary.simpleMessage("Спробувати знову"),
    "searchFavoritesHint": MessageLookupByLibrary.simpleMessage(
      "Пошук у вибраному",
    ),
    "searchHint": MessageLookupByLibrary.simpleMessage("Пошук"),
    "settingsTitle": MessageLookupByLibrary.simpleMessage("Налаштування"),
    "themeDark": MessageLookupByLibrary.simpleMessage("Темна тема"),
    "themeLight": MessageLookupByLibrary.simpleMessage("Світла тема"),
    "themeSystem": MessageLookupByLibrary.simpleMessage("Системна тема"),
    "toCart": MessageLookupByLibrary.simpleMessage("До кошика"),
    "toFavorites": MessageLookupByLibrary.simpleMessage("В обране"),
    "total": m0,
  };
}
