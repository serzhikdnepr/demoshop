import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:test_shop/app/di/injector.dart';
import 'package:test_shop/core/config/app_router.dart';
import 'package:test_shop/core/config/app_theme.dart';
import 'package:test_shop/features/favorites/presentation/cubit/favorite_cubit.dart';
import 'package:test_shop/features/settings/presentation/cubit/theme_cubit.dart';

import '../generated/l10n.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<ThemeCubit>()..getThemeMode()),
        BlocProvider.value(value: sl<FavoriteCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            onGenerateTitle: (ctx) => S.of(ctx).appTitle,
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en'),
              Locale('uk'),
            ],
            localeResolutionCallback: (locale, supported) {
              if (locale == null) return const Locale('uk');
              for (final s in supported) {
                if (s.languageCode == locale.languageCode) return s;
              }
              return const Locale('uk');
            },
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }
}
