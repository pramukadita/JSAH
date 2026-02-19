import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'login_page.dart';
import 'home_package.dart'; // pastikan ada file home_package.dart

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final box = GetStorage();
  bool isDark = false;

  @override
  void initState() {
    super.initState();
    isDark = box.read('darkMode') ?? false;
  }

  void updateTheme(bool value) {
    setState(() {
      isDark = value;
      box.write('darkMode', value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter App',
      debugShowCheckedModeBanner: false,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: LoginPage(onThemeChanged: updateTheme),
    );
  }
}
