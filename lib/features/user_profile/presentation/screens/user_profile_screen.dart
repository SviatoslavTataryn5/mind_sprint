import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mind_sprint/features/user_profile/presentation/cubit/user_profile_cubit.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Налаштування')),
      body: BlocBuilder<UserProfileCubit, UserProfileState>(
        builder: (context, state) {
          return ListView(
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.dark_mode),
                title: const Text('Темна тема'),
                value: state.themeMode == ThemeMode.dark,
                onChanged: (bool value) {
                  context.read<UserProfileCubit>().toggleTheme(value);
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text('Мова додатка'),
                trailing: DropdownButton<String>(
                  value: state.locale.languageCode,
                  underline: const SizedBox(),
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      context.read<UserProfileCubit>().setLocale(newValue);
                    }
                  },
                  items: const [
                    DropdownMenuItem(value: 'uk', child: Text('Українська')),
                    DropdownMenuItem(value: 'en', child: Text('English')),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}