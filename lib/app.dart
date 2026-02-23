import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wastemonie_mobile_app_v2/core/helpers/helpers.dart';
import 'package:wastemonie_mobile_app_v2/core/routes/app_routes.dart';
import 'package:wastemonie_mobile_app_v2/core/style/theme.dart';
import 'package:wastemonie_mobile_app_v2/viewmodels/theme_viewmodel.dart';
import 'l10n/app_localizations.dart';

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _ConsumerMyAppState();
}

class _ConsumerMyAppState extends ConsumerState<MyApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await themeViewModel.value.init();
    });
  }

  @override
  void didChangePlatformBrightness() {
    super.didChangePlatformBrightness();

    if (themeViewModel.value.themeMode == ThemeMode.system) {
      final isDarkMode = Theme.brightnessOf(context) == Brightness.dark;

      themeViewModel.value.setThemeMode(
        isDarkMode ? ThemeMode.dark : ThemeMode.light,
      );
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeViewModel,
      builder: (context, themeMode, child) => MaterialApp.router(
        restorationScopeId: "root_restoration_scope_id",
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        locale: const Locale('en'),
        supportedLocales: const [Locale('en'), Locale('fr')],
        debugShowCheckedModeBanner: false,
        routerConfig: AppRoutes.router,
        theme: themeMode.themeMode == ThemeMode.dark
            ? AppTheme.darkTheme
            : AppTheme.lightTheme,
        // Prevent app from following system text scale
        builder: (context, child) {
          return Listener(
            onPointerDown: (details) {
              // ref.read(appLockViewModel.notifier).startTimer();
            },
            child: MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: AppHelpers.screenSize(context).isLarge()
                    ? const TextScaler.linear(1.3)
                    : TextScaler.noScaling,
              ),
              child: child!,
            ),
          );
        },
      ),
    );
  }
}
