import 'package:flutter/material.dart';
import 'package:islami/core/routes/app_routes.dart';
import 'package:islami/models/hadeth.dart';
import 'package:islami/models/sura.dart';
import 'package:islami/ui/hadeth_details/hadeth_details_screens.dart';
import 'package:islami/ui/home/home_screens.dart';
import 'package:islami/ui/onboarding/onboarding_screens.dart';
import 'package:islami/ui/splash/splash_screens.dart';
import 'package:islami/ui/suradetails/sura_details_screens.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        AppRoutes.splash: (_) => SplashScreens(),
        AppRoutes.home: (_) => HomeScreens(),
        AppRoutes.onBoarding: (_) => OnboardingScreens(),
        AppRoutes.suraDetails: (context) {
          Sura sura = ModalRoute.of(context)?.settings.arguments as Sura;
          return SuraDetailsScreens(sura: sura);
        },
        AppRoutes.hadethDetails: (context) {
          Hadeth hadeth = ModalRoute.of(context)?.settings.arguments as Hadeth;
          return HadethDetailsScreens(hadeth: hadeth);
        },
      },
      initialRoute: AppRoutes.splash,
    );
  }
}
