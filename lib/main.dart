import 'package:flutter/material.dart';
import 'src/screens/main_shell.dart';
import 'src/state/app_state.dart';
import 'src/theme/app_theme.dart';

void main() {
  runApp(const GimBooksApp());
}

class GimBooksApp extends StatefulWidget {
  const GimBooksApp({super.key});

  @override
  State<GimBooksApp> createState() => _GimBooksAppState();
}

class _GimBooksAppState extends State<GimBooksApp> {
  final GimBooksState _appState = GimBooksState();

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GimBooksScope(
      state: _appState,
      child: MaterialApp(
        title: 'GimBooks',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        home: const MainShell(),
      ),
    );
  }
}
