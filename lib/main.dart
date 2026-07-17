import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:simple/pages/auth/sign_in_page.dart';
import 'package:simple/pages/auth/sign_up_page.dart';
import 'package:simple/pages/home/home_screen.dart';
import 'package:simple/pages/splash/splash_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  dotenv.load(fileName: '.env');
  await Supabase.initialize(
    url: dotenv.env['PROJECT_URL']!,
    anonKey: dotenv.env['API_KEY']!,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/signin",
      getPages: [
        GetPage(name: "/", page: () => SplashScreen()),
        GetPage(name: "/signin", page: () => SignInPage()),
        GetPage(name: "/signup", page: () => SignUpPage()),
        GetPage(name: "/home", page: () => HomeScreen()),
      ],
    );
  }
}
