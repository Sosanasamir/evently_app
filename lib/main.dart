import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:evently/add_event_screen.dart';
import 'package:evently/firebase/firebase_options.dart';
import 'package:evently/forget_password_screen.dart';
import 'package:evently/home_screen.dart';
import 'package:evently/login_screen.dart';
import 'package:evently/onboarding/intro_screen.dart';
import 'package:evently/onboarding/onboarding_screen.dart';
import 'package:evently/providers/auth_provider.dart';
import 'package:evently/providers/home_page_provider.dart';
import 'package:evently/providers/provider_theme.dart';
import 'package:evently/sign_up_screen.dart';
import 'package:evently/splash_screen.dart';
import 'package:evently/theme/my_theme_data.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseFirestore.instance.enableNetwork();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en', 'US'), Locale('ar', 'EG')],
      path: 'assets/translation',
      fallbackLocale: Locale('en', 'US'),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => ProviderTheme()),
          ChangeNotifierProvider(create: (context) => AuthProvider()),
          ChangeNotifierProvider(create: (context) => HomePageProvider()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ProviderTheme>(context);
    var authProvider = Provider.of<AuthProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: MyThemeData.lightTheme,
      darkTheme: MyThemeData.darkTheme,
      themeMode: provider.themeMode,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      initialRoute: authProvider.isLoggedIn ? 'home' : 'splash',
      routes: {
        'splash': (context) => SplashScreen(),
        'intro': (context) => IntroScreen(),
        'onboarding': (context) => OnboardingScreen(),
        'login': (context) => LoginScreen(),
        'forgetpassword': (context) => ForgetPasswordScreen(),
        'signup': (context) => SignUpScreen(),
        'home': (context) => HomeScreen(),
        'addEvent': (context) => AddEventScreen(),
        // 'details': (context) => EventDetails(),
        // 'edit': (context) => EditEventScreen(),
      },
    );
  }
}
