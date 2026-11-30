import 'package:flutter/material.dart';
import '../../features/article_web_view/article_web_view_screen.dart';
import '../../features/search/search_screen.dart';

class AppRoutes {
  static const String onboardingScreen = 'onboardingScreen';
  static const String homeScreen = 'homeScreen';
  static const String loginScreen = 'loginScreen';
  static const String splashScreen = 'splashScreen';
  static const String registerScreen = 'registerScreen';
  static const String forgetPassScreen = 'forgetPassScreen';
  static const String articleWebViewScreen = 'articleWebViewScreen';
  static const String searchScreen = 'searchScreen';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == articleWebViewScreen) {
      final args = settings.arguments as ArticleWebViewArgs;
      return MaterialPageRoute(
        builder: (context) => ArticleWebViewScreen(args: args),
      );
    } else if (settings.name == searchScreen) {
      return MaterialPageRoute(
        builder: (context) => const SearchScreen(),
      );
    }
    return null;
  }
}
