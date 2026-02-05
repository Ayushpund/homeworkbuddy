import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/providers/app_state_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  await dotenv.load(fileName: ".env");

  runApp(const ProviderScope(child: HomeworkBuddyApp()));
}

class HomeworkBuddyApp extends ConsumerWidget {
  const HomeworkBuddyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appState = ref.watch(appStateControllerProvider);

    return MaterialApp.router(
      title: 'HomeworkBuddy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.getTheme(appState.selectedTheme),
      routerConfig: router,
    );
  }
}
