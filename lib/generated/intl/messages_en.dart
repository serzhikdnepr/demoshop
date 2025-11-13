// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(amount) => "Total: ${amount}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "addedToCart": MessageLookupByLibrary.simpleMessage("Added to cart"),
    "appTitle": MessageLookupByLibrary.simpleMessage("Test Shop"),
    "browserTitle": MessageLookupByLibrary.simpleMessage("Google"),
    "cartEmpty": MessageLookupByLibrary.simpleMessage("Cart is empty"),
    "cartTitle": MessageLookupByLibrary.simpleMessage("Cart"),
    "catalogTitle": MessageLookupByLibrary.simpleMessage("Catalog"),
    "favoritesEmpty": MessageLookupByLibrary.simpleMessage("Empty for now"),
    "favoritesTitle": MessageLookupByLibrary.simpleMessage("Favorites"),
    "openBrowser": MessageLookupByLibrary.simpleMessage("Open browser"),
    "productDetailsTitle": MessageLookupByLibrary.simpleMessage(
      "Product Details",
    ),
    "retry": MessageLookupByLibrary.simpleMessage("Try again"),
    "searchFavoritesHint": MessageLookupByLibrary.simpleMessage(
      "Search favorites",
    ),
    "searchHint": MessageLookupByLibrary.simpleMessage("Search"),
    "settingsTitle": MessageLookupByLibrary.simpleMessage("Settings"),
    "themeDark": MessageLookupByLibrary.simpleMessage("Dark Theme"),
    "themeLight": MessageLookupByLibrary.simpleMessage("Light Theme"),
    "themeSystem": MessageLookupByLibrary.simpleMessage("System Theme"),
    "toCart": MessageLookupByLibrary.simpleMessage("To cart"),
    "toFavorites": MessageLookupByLibrary.simpleMessage("To favorites"),
    "total": m0,
  };
}
