import 'package:flutter/material.dart';
import 'package:mind_sprint/app.dart';
import 'package:mind_sprint/core/di/injection.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
  await di.init();
  runApp(const App());
}
