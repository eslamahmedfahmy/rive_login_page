import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:rive/rive.dart' show RiveNative;
import 'home_page.dart';
import 'login_page.dart';
import 'register_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await RiveNative.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          appBarTheme: const AppBarTheme(
            elevation: 0,
            systemOverlayStyle: SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
            ),
          ),
        ),
        title: "rive animation",
        initialRoute: "/",
        routes: {
          "/": (context) => const LoginPage(),
          "/HomePage": (context) => const HomePage(),
          "/loginPage": (context) => const LoginPage(),
          "/registerPage": (context) => const RegisterPage(),
        },
      ),
    );
  }
}
