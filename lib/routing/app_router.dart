import 'package:flutter/material.dart';
import '../ui/calculator/calculator_screen.dart';
import '../ui/lorem/lorem_screen.dart';
import '../ui/lorem/bacon_screen.dart';

//route model- the page the user wants to be on
class AppRoute {
  final String path;
  const AppRoute(this.path);
}

//
class AppRouteInformationParser extends RouteInformationParser<AppRoute> {
  
  @override
  Future<AppRoute> parseRouteInformation(RouteInformation routeInformation) async {
    return AppRoute(routeInformation.uri.path);
  }

  @override
  RouteInformation restoreRouteInformation(AppRoute configuration) {
    return RouteInformation(uri: Uri.parse(configuration.path));
  }
}


class AppRouterDelegate extends RouterDelegate<AppRoute> with ChangeNotifier, PopNavigatorRouterDelegateMixin<AppRoute> {

  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  // knowing current page
  AppRoute _currentRoute = AppRoute("/");

  @override
  AppRoute get currentConfiguration => _currentRoute;

  void navigateTo(String path) {
    _currentRoute = AppRoute(path);
    notifyListeners();
  }

  @override
  Future<void> setNewRoutePath(AppRoute configuration) async {
    _currentRoute = configuration;
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      pages: [
        if (_currentRoute.path == "/")
        MaterialPage(child: CalculatorScreen()),
        if (_currentRoute.path == "/lorem")
         MaterialPage(child: LoremScreen()),
         if (_currentRoute.path == "/bacon")
          MaterialPage(child: BaconScreen()),
      ],
      onDidRemovePage: (page) {},
    );
  }
}