import 'package:easy_localization/easy_localization.dart';
import 'package:evently/onboarding/onboarding_screen.dart';
import 'package:evently/providers/provider_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  IntroScreenState createState() => IntroScreenState();
}

class IntroScreenState extends State<IntroScreen> {
  String currentState = "en";
  String currentMode = "light";
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ProviderTheme>(context);
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        title: Image.asset('images/logo.png', height: 60),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 28,
          children: [
            Image.asset(
              'images/onboarding.png',
              height: 350,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Text(
              "onboardingTitle".tr(),
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "onboardingSubTitle".tr(),
              style: Theme.of(context).textTheme.displayMedium,
            ),
            Row(
              children: [
                Text(
                  "language".tr(),
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: currentState == "en"
                        ? Color.fromRGBO(14, 58, 153, 1)
                        : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      currentState = "en";
                      context.setLocale(Locale("en", "US"));
                    });
                  },
                  child: Text(
                    'English',
                    style: TextStyle(
                      color: currentState == "en"
                          ? Colors.white
                          : Color.fromRGBO(14, 58, 153, 1),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                SizedBox(width: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: currentState == "ar"
                        ? Color.fromRGBO(14, 58, 153, 1)
                        : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    setState(() {
                      currentState = "ar";
                      context.setLocale(Locale("ar", "EG"));
                    });
                  },
                  child: Text(
                    'Arabic',
                    style: TextStyle(
                      color: currentState == "ar"
                          ? Colors.white
                          : Color.fromRGBO(14, 58, 153, 1),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  "theme".tr(),
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                Spacer(),
                IconButton(
                  onPressed: () {
                    setState(() {
                      currentMode = "light";
                      provider.changeTheme(ThemeMode.light);
                    });
                  },
                  icon: Icon(
                    Icons.sunny,
                    color: currentMode == "light"
                        ? Colors.white
                        : Color.fromRGBO(14, 58, 153, 1),
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: currentMode == "light"
                        ? Color.fromRGBO(14, 58, 153, 1)
                        : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                IconButton(
                  onPressed: () {
                    setState(() {
                      currentMode = "dark";
                      provider.changeTheme(ThemeMode.dark);
                    });
                  },
                  icon: Icon(
                    Icons.nightlight_round,
                    color: currentMode == "dark"
                        ? Colors.white
                        : Color.fromRGBO(14, 58, 153, 1),
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: currentMode == "dark"
                        ? Color.fromRGBO(14, 58, 153, 1)
                        : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => OnboardingScreen()),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    "letsStart".tr(),
                    style: Theme.of(context).textTheme.displayLarge,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
