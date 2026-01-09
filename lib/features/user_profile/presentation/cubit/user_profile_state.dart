part of 'user_profile_cubit.dart';


class UserProfileState extends Equatable {
  final Locale locale;
  final ThemeMode themeMode;

  const UserProfileState({
    required this.locale,
    required this.themeMode,
  });

  factory UserProfileState.initial() {
    return const UserProfileState(
      locale: Locale('uk'),
      themeMode: ThemeMode.light,
    );
  }

  UserProfileState copyWith({
    Locale? locale,
    ThemeMode? themeMode,
  }) {
    return UserProfileState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  @override
  List<Object> get props => [locale, themeMode];
}