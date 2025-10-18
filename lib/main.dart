import 'package:add_notes/pages/notes_page.dart';
import 'package:add_notes/theme.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.system);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imt3bGRqbm1raGFmb3FucG11dWhiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjA2MzQwNDksImV4cCI6MjA3NjIxMDA0OX0.uIRejXquvQA4RjtCwOrkO64lvMts2QZDySJRZVClcVY',
    url: 'https://kwldjnmkhafoqnpmuuhb.supabase.co',
  );
  _initThemeListener();
  runApp(const MyApp());
}

void _initThemeListener() {
  final platformDispatcher = WidgetsBinding.instance.platformDispatcher;

  themeNotifier.value = platformDispatcher.platformBrightness == Brightness.dark
      ? ThemeMode.dark
      : ThemeMode.light;

  platformDispatcher.onPlatformBrightnessChanged = () {
    final newBrightness = platformDispatcher.platformBrightness;
    themeNotifier.value = newBrightness == Brightness.dark
        ? ThemeMode.dark
        : ThemeMode.light;
  };
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, mode, __) {
        return MaterialApp(
          title: 'NoTeS ApP',
          debugShowCheckedModeBanner: false,
          themeMode: mode,
          theme: buildLightTheme(),
          darkTheme: buildDarkTheme(),
          home: const NotesPage(),
        );
      },
    );
  }
}
