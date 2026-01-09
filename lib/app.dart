import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // Додано для роботи з Bloc
import 'package:mind_sprint/config/routes/app_router.dart';
import 'package:mind_sprint/config/theme/app_theme.dart';
import 'package:mind_sprint/core/di/injection.dart' as di;
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:mind_sprint/features/user_profile/presentation/cubit/user_profile_cubit.dart';
import 'generated/l10n.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserProfileCubit(),
      child: BlocBuilder<UserProfileCubit, UserProfileState>(
        builder: (context, state) {
          return MaterialApp.router(
            title: 'Mind Sprint',
            debugShowCheckedModeBanner: false,
            locale: state.locale,
            themeMode: state.themeMode,
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            routerConfig: di.sl<AppRouter>().router,
          );
        },
      ),
    );
  }
}