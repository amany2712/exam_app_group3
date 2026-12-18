import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/config/go_router/route_configuration.dart';
import 'package:exam_app/core/storage/token_storage.dart';
import 'package:exam_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();

  // Load the remembered token (if "Remember me" was ticked) BEFORE the
  // router starts: its redirect reads TokenStorage to pick Home or Login.
  await getIt<TokenStorage>().loadPersistedToken();


  // Load the remembered token (if "Remember me" was ticked) BEFORE the
  // router starts: its redirect reads TokenStorage to pick Home or Login.
  //await getIt<TokenStorage>().loadPersistedToken();

  runApp(const ExamApp());
}

class ExamApp extends StatelessWidget {
  const ExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: goRouter,
      theme: AppTheme.lightTheme,
      home: const Scaffold(
        body: Center(
          child: Text('Hello, World!'),
        ),
      ),
    );
  }
}