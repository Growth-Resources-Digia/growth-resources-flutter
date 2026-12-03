import 'package:digia_engage/digia_engage.dart';
import 'package:flutter/material.dart';

import '../digia/digia_service.dart';
import '../screens/splash_screen.dart';
import '../source/source_layer.dart';
import '../theme/app_theme.dart';

class ShowcaseApp extends StatefulWidget {
  const ShowcaseApp({super.key});

  @override
  State<ShowcaseApp> createState() => _ShowcaseAppState();
}

class _ShowcaseAppState extends State<ShowcaseApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digia x Flutter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      navigatorKey: _navigatorKey,
      // Screen names are reported to Digia by the demo store itself, so the
      // native tab never fires Digia campaigns. The host only needs the
      // navigator to present Digia's full-screen story viewer.
      // The source layer goes above DigiaHost so no campaign surface, from
      // Digia or from the app, ever covers it.
      builder: (context, child) => Stack(
        fit: StackFit.expand,
        children: [
          if (DigiaService.isReady)
            DigiaHost(navigatorKey: _navigatorKey, child: child!)
          else
            child!,
          SourceLayer(navigatorKey: _navigatorKey),
        ],
      ),
      home: const SplashScreen(),
    );
  }
}
