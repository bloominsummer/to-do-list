import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/src/logic/providers/auth_provider.dart';
import 'package:myapp/src/logic/providers/task_provider.dart';
import 'package:myapp/src/ui/screens/auth/login_screen.dart';
import 'package:myapp/src/ui/screens/main/home_screen.dart';
import 'package:myapp/src/ui/screens/main/add_edit_task_screen.dart';
import 'package:myapp/src/data/models/task.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProxyProvider<AuthProvider, TaskProvider>(
          create: (_) => TaskProvider(),
          update: (context, authProvider, taskProvider) {
            if (authProvider.user != null) {
              taskProvider!.init(authProvider.user!.uid);
            }
            return taskProvider!;
          },
        ),
      ],
      child: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          final router = _buildRouter(authProvider.isAuthenticated);

          return MaterialApp.router(
            title: 'TaskMaster',
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            themeMode: ThemeMode.system,
            routerConfig: router,
          );
        },
      ),
    );
  }

  GoRouter _buildRouter(bool isAuthenticated) {
    return GoRouter(
      initialLocation: isAuthenticated ? '/' : '/login',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
          routes: [
            GoRoute(
              path: 'add',
              builder: (context, state) => const AddEditTaskScreen(),
            ),
            GoRoute(
              path: 'edit',
              builder: (context, state) => AddEditTaskScreen(task: state.extra as Task?),
            ),
          ],
        ),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
      ],
      redirect: (context, state) {
        final bool loggingIn = state.matchedLocation == '/login';
        if (!isAuthenticated && !loggingIn) return '/login';
        if (isAuthenticated && loggingIn) return '/';
        return null;
      },
    );
  }
}
