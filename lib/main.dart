import 'package:flutter/material.dart';
import 'Data/Expense_data.dart';
import 'Screens/tabs_manager.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  await Hive.initFlutter();
  await Hive.openBox("expense_database");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(create: (context) => ExpenseData(),
      builder: (context,child) =>  MaterialApp(
        title: 'Spend Sense',
        home: const tabs_manager(),
        debugShowCheckedModeBanner: false,
        //darkTheme: ThemeData.dark().copyWith(useMaterial3: true),
        theme: ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
  scaffoldBackgroundColor: const Color(0xFFF8FAFC),
  appBarTheme: const AppBarTheme(
    centerTitle: true,
    elevation: 0,
    backgroundColor: Color(0xFF2563EB),
    foregroundColor: Colors.white
  ),
  cardTheme: const CardTheme(
    elevation: 1,
    margin: EdgeInsets.all(12),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(18)))
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(style: ButtonStyle(
    shape: MaterialStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(14)))),
    padding: MaterialStatePropertyAll(EdgeInsets.symmetric(horizontal: 18, vertical: 14))
  )),
  inputDecorationTheme: const InputDecorationTheme(
    border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(14))),
    filled: true,
    fillColor: Color(0xFFFFFFFF)
  )
),
      ),
    );
  }
}