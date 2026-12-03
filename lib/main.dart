import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app/showcase_app.dart';
import 'digia/digia_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await DigiaService.initialize();
  runApp(const ShowcaseApp());
}
