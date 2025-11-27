import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:novel/screens/home_page.dart';
import 'theme.dart';

/// Main entry point for the application
///
/// This sets up:
/// - Provider state management (ThemeProvider, CounterProvider)
/// - go_router navigation
/// - Material 3 theming with light/dark modes
void main() {
  // Initialize the app
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MultiProvider wraps the app to provide state to all widgets
    // When adding new providers, include them in the providers list below
    return MultiProvider(
      providers: [
        // TODO (agent): Add new providers here as you extend the app
        // Example:
        // ChangeNotifierProvider(create: (_) => UserProvider()),
      ],

      child: MaterialApp.router(
        title: '', // TODO (agent): Update the title of the app
        debugShowCheckedModeBanner: false,

        // Theme configuration
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: ThemeMode.system,

        // Router configuration
        // TODO (agent): Replace with AppRouter.router when you have more
        // routes. Use context.go() or context.push() to navigate to the routes.
        routerConfig: GoRouter(
          routes: [
            GoRoute(
              path: '/',
              name: 'home',
              pageBuilder: (context, state) => NoTransitionPage(
                child:
                    const HomePage(), // TODO (agent): Implement the home page
              ),
            ),
          ],
        ),
      ),
    );
  }
}
