import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'theme.dart';
import 'screens/mobile.dart';
import 'screens/desktop.dart';

void main() => runApp(const YarMarketApp());

class YarMarketApp extends StatelessWidget {
  const YarMarketApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'یارمارکت',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        locale: const Locale('fa', 'IR'),
        supportedLocales: const [Locale('fa', 'IR')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        builder: (c, w) => Directionality(textDirection: TextDirection.rtl, child: w!),
        home: const Root(),
      );
}

class Root extends StatefulWidget {
  const Root({super.key});
  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  bool entered = false;
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width >= 900;
    if (wide) return const DesktopDashboard();
    if (!entered) return SplashScreen(onEnter: () => setState(() => entered = true));
    return const MobileShell();
  }
}
