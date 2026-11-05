import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:taskat/Core/constants/colors.dart';
import 'package:taskat/Core/services/local_helper.dart';
import 'package:taskat/Pages/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await LocalHelper.init();


  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: LocalHelper.userBox.listenable(
        keys: [LocalHelper.kMode],
      ),
      builder: (context, userBox, child) {
        final isDarkMode =
            userBox.get(LocalHelper.kMode, defaultValue: false) as bool;
        return ScreenUtilInit(
          designSize: const Size(375, 812),
          builder: (_, child) {
            return MaterialApp(
              builder: (context, child) {
                return MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: TextScaler.noScaling),
                  child: child!,
                );
              },
              debugShowCheckedModeBanner: false,
              themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,

              // --- Light Theme Configuration ---
              theme: ThemeData(
                brightness: Brightness.light,
                scaffoldBackgroundColor: Appcolor.wite,
                primaryColor: Appcolor.primaryColor,
                appBarTheme: AppBarTheme(
                  backgroundColor: Appcolor.wite,
                  centerTitle: true,
                ),
                inputDecorationTheme: _buildInputTheme(),
              ),

              // --- Dark Theme Configuration ---
              darkTheme: ThemeData(
                brightness: Brightness.dark,
                scaffoldBackgroundColor: const Color(0xff121212),
                primaryColor: Appcolor.primaryColor,
                appBarTheme: const AppBarTheme(
                  backgroundColor: Color(0xff121212),
                  centerTitle: true,
                ),
                inputDecorationTheme: _buildInputTheme(isDark: true),
                textTheme: TextTheme(
                  bodyLarge: TextStyle(color: Colors.white),
                  bodyMedium: TextStyle(color: Colors.white.withOpacity(0.7)),
                ),
              ),

              home: Splashscreen(),
            );
          },
        );
      },
    );
  }

  InputDecorationTheme _buildInputTheme({bool isDark = false}) {
    return InputDecorationTheme(
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Appcolor.primaryColor),
        borderRadius: BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Appcolor.primaryColor),
      ),
    );
  }
}
