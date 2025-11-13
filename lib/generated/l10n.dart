// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Тестовий магазин`
  String get appTitle {
    return Intl.message(
      'Тестовий магазин',
      name: 'appTitle',
      desc: '',
      args: [],
    );
  }

  /// `Каталог`
  String get catalogTitle {
    return Intl.message('Каталог', name: 'catalogTitle', desc: '', args: []);
  }

  /// `Пошук`
  String get searchHint {
    return Intl.message('Пошук', name: 'searchHint', desc: '', args: []);
  }

  /// `Відкрити браузер`
  String get openBrowser {
    return Intl.message(
      'Відкрити браузер',
      name: 'openBrowser',
      desc: '',
      args: [],
    );
  }

  /// `Кошик`
  String get cartTitle {
    return Intl.message('Кошик', name: 'cartTitle', desc: '', args: []);
  }

  /// `Вибране`
  String get favoritesTitle {
    return Intl.message('Вибране', name: 'favoritesTitle', desc: '', args: []);
  }

  /// `Налаштування`
  String get settingsTitle {
    return Intl.message(
      'Налаштування',
      name: 'settingsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Деталі товару`
  String get productDetailsTitle {
    return Intl.message(
      'Деталі товару',
      name: 'productDetailsTitle',
      desc: '',
      args: [],
    );
  }

  /// `В обране`
  String get toFavorites {
    return Intl.message('В обране', name: 'toFavorites', desc: '', args: []);
  }

  /// `Додано до кошика`
  String get addedToCart {
    return Intl.message(
      'Додано до кошика',
      name: 'addedToCart',
      desc: '',
      args: [],
    );
  }

  /// `До кошика`
  String get toCart {
    return Intl.message('До кошика', name: 'toCart', desc: '', args: []);
  }

  /// `Пошук у вибраному`
  String get searchFavoritesHint {
    return Intl.message(
      'Пошук у вибраному',
      name: 'searchFavoritesHint',
      desc: '',
      args: [],
    );
  }

  /// `Поки порожньо`
  String get favoritesEmpty {
    return Intl.message(
      'Поки порожньо',
      name: 'favoritesEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Кошик порожній`
  String get cartEmpty {
    return Intl.message(
      'Кошик порожній',
      name: 'cartEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Всього: {amount}`
  String total(Object amount) {
    return Intl.message(
      'Всього: $amount',
      name: 'total',
      desc: '',
      args: [amount],
    );
  }

  /// `Google`
  String get browserTitle {
    return Intl.message('Google', name: 'browserTitle', desc: '', args: []);
  }

  /// `Спробувати знову`
  String get retry {
    return Intl.message('Спробувати знову', name: 'retry', desc: '', args: []);
  }

  /// `Системна тема`
  String get themeSystem {
    return Intl.message(
      'Системна тема',
      name: 'themeSystem',
      desc: '',
      args: [],
    );
  }

  /// `Світла тема`
  String get themeLight {
    return Intl.message('Світла тема', name: 'themeLight', desc: '', args: []);
  }

  /// `Темна тема`
  String get themeDark {
    return Intl.message('Темна тема', name: 'themeDark', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'uk'),
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'en', countryCode: 'GB'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
