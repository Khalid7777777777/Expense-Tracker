import 'package:expense_tracker/widgets/expenses.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) => runApp(const MyApp()));
}

var myColorScheme =
    ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 22, 55, 77));
var myDarkColorScheme =
    ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 22, 55, 77));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData().copyWith(
          colorScheme: myColorScheme,
          iconTheme:
              IconThemeData().copyWith(color: myColorScheme.onPrimaryContainer),
          appBarTheme: AppBarTheme().copyWith(
              backgroundColor: myColorScheme.onPrimaryContainer,
              foregroundColor: myColorScheme.primaryContainer),
          cardTheme: CardThemeData().copyWith(
              color: myColorScheme.secondaryContainer,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8)),
          elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                  backgroundColor: myColorScheme.primaryContainer)),
          textTheme: ThemeData().textTheme.copyWith(
              titleLarge: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: myColorScheme.onSecondaryContainer,
                  fontSize: 30),
              titleMedium: TextStyle(
                fontWeight: FontWeight.w900,
                color: myColorScheme.primary,
                fontSize: 18,
              ))),
      darkTheme: ThemeData.dark().copyWith(
          colorScheme: myColorScheme,
          iconTheme: IconThemeData()
              .copyWith(color: myDarkColorScheme.onPrimaryContainer),
          appBarTheme: AppBarTheme().copyWith(
              backgroundColor: myDarkColorScheme.onPrimaryContainer,
              foregroundColor: myDarkColorScheme.primaryContainer),
          cardTheme: CardThemeData().copyWith(
              color: myDarkColorScheme.secondaryContainer,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8)),
          elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
            backgroundColor: myDarkColorScheme.onPrimaryContainer,
            foregroundColor: myDarkColorScheme.primaryContainer,
          )),
          textTheme: ThemeData().textTheme.copyWith(
              titleLarge: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: myDarkColorScheme.onSecondaryContainer,
                  fontSize: 30),
              titleMedium: TextStyle(
                fontWeight: FontWeight.w900,
                color: myDarkColorScheme.primary,
                fontSize: 18,
              )),
          bottomSheetTheme: BottomSheetThemeData().copyWith(
            backgroundColor: myDarkColorScheme.primaryContainer,
          )),
      home: const Expenses(),
    );
  }
}
