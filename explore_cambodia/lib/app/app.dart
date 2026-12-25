import 'package:flutter/material.dart';

import '../screens/shell/main_shell.dart';
import '../services/app_state.dart';
import 'theme/app_theme.dart';

class ExploreCambodiaApp extends StatelessWidget {
  const ExploreCambodiaApp({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: state,
      child: ListenableBuilder(
        listenable: state,
        builder: (context, _) => MaterialApp(
          title: 'Explore Cambodia',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: state.themeMode,
          home: const MainShell(),
        ),
      ),
    );
  }
}
