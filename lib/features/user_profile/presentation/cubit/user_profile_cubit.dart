import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'user_profile_state.dart';


class UserProfileCubit extends Cubit<UserProfileState> {
  UserProfileCubit() : super(UserProfileState.initial());

  Object fetchUserProfile() {
    return {};
  }

  void updateUserProfile(Object updatedProfile) {
  }

  void setLocale(String languageCode) {
    emit(state.copyWith(locale: Locale(languageCode)));
  }

  void toggleTheme(bool isDark) {
    emit(state.copyWith(
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
    ));
  }
}
