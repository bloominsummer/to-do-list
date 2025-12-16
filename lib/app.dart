import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/src/logic/providers/auth_provider.dart';
import 'package:myapp/src/logic/providers/task_provider.dart';
import 'package:myapp/src/ui/screens/auth/login_screen.dart';
import 'package:myapp/src/ui/screens/main/home_screen.dart';
import 'package:myapp/src/ui/screens/main/add_edit_task_screen.dart';
import 'package:myapp/src/data/models/task.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final AuthProvider _authProvider;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _authProvider = AuthProvider();
    _router = GoRouter(
      refreshListenable: _authProvider,
      initialLocation: '/',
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
              builder: (context, state) =>
                  AddEditTaskScreen(task: state.extra as Task?),
            ),
          ],
        ),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
      ],
      redirect: (BuildContext context, GoRouterState state) {
        final bool isAuthenticated = _authProvider.user != null;
        final bool isLoggingIn = state.matchedLocation == '/login';

        if (!isAuthenticated && !isLoggingIn) {
          return '/login';
        }

        if (isAuthenticated && isLoggingIn) {
          return '/';
        }

        return null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _authProvider),
        ChangeNotifierProxyProvider<AuthProvider, TaskProvider>(
          create: (_) => TaskProvider(),
          update: (context, auth, tasks) {
            if (auth.user != null && tasks != null) {
              tasks.init(auth.user!.uid);
            }
            return tasks ?? TaskProvider();
          },
        ),
      ],
      child: MaterialApp.router(
        title: 'TaskMaster',
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: ThemeMode.system,
        routerConfig: _router,
      ),
    );
  }
}
