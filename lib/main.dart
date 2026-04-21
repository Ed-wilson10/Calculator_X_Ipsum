import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ui/calculator/calculator_provider.dart';
import 'routing/app_router.dart';
import 'ui/lorem/lorem_provider.dart';

void main() {
  runApp(
    const MyApp(),
  );
} 

class MyApp extends StatefulWidget {
  const MyApp({super.key});

@override
State<MyApp> createState() => _MyAppState();

}

class _MyAppState extends State<MyApp> {

 final  appRouter = AppRouterDelegate();
 final parser = AppRouteInformationParser();

  @override
  Widget build(BuildContext context) {
    //for creating router instances
   

      return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => CalculatorProvider()),
      ChangeNotifierProvider(create: (_) => LoremProvider()),
      ChangeNotifierProvider(create: (_) => appRouter),
    ],
    child: MaterialApp.router(
      title: 'Calulator X Ipsum' ,
      debugShowCheckedModeBanner: false,
      routerDelegate: appRouter,
      routeInformationParser: parser,
    ),
  );
  }

}