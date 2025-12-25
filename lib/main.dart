import 'package:flutter/material.dart';
import 'package:islami_app_final/layout/home_layout.dart';
import 'package:islami_app_final/moduls/hadeth/hadeth_details.dart';
import 'package:islami_app_final/moduls/quran/sura_details_view.dart';
import 'package:islami_app_final/moduls/splash/splash_view.dart';
import 'package:islami_app_final/settings_provider.dart';
import 'package:provider/provider.dart';

import 'core/style/app_theme.dart';
import 'l10n/app_localizations.dart';

void main() async {
  runApp(
    ChangeNotifierProvider(
      create: (context) => SettingProvider()
        ..getLang()
        ..getTheme(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<SettingProvider>(context);
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: provider.themeMode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(provider.CurrentLanguage),
      initialRoute: SplashView.routeName,
      routes: {
        SplashView.routeName: (context) => const SplashView(),
        HomeLayout.routeName: (context) => HomeLayout(),
        SuraDetailsView.routeName: (context) => SuraDetailsView(),
        HadethDetailsVeiw.routeName: (context) => HadethDetailsVeiw(),
      },
    );
  }
}
