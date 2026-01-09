import 'package:go_router/go_router.dart';
import 'package:mind_sprint/config/routes/app_routes.dart';
import 'package:mind_sprint/features/auth/presentation/screens/login_screen.dart';
import 'package:mind_sprint/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:mind_sprint/features/history/presentation/screens/history_screen.dart';
import 'package:mind_sprint/features/home/presentation/screens/home_screen.dart';
import 'package:mind_sprint/features/main_wrapper/presentation/screens/main_wrapper_screen.dart';
import 'package:mind_sprint/features/techniques/presentation/screens/techniques_screen.dart';
import 'package:mind_sprint/features/user_profile/presentation/screens/user_profile_screen.dart';

class AppRouter {
  late final router = GoRouter(
    initialLocation: AppRoutes.loginPath,
    routes: [
      GoRoute(
        path: AppRoutes.loginPath,
        name: AppRoutes.loginName,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.signupPath,
        name: AppRoutes.signupName,
        builder: (_, __) => const SignUpScreen(),
      ),

      StatefulShellRoute.indexedStack(
        builder: (_, __, shell) => MainWrapperScreen(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.homePath,
                name: AppRoutes.homeName,
                builder: (_, __) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.techniquesPath,
                name: AppRoutes.techniquesName,
                builder: (_, __) => const TechniquesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.historyPath,
                name: AppRoutes.historyName,
                builder: (_, __) => const HistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.userProfilePath,
                name: AppRoutes.userProfileName,
                builder: (_, __) => const UserProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
