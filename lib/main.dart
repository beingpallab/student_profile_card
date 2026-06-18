import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'student_profile_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ScreenUtilInit makes the whole app responsive.
    // designSize is the reference screen size the UI was designed for
    // (a common baseline phone size in dp).
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Student Profile App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.indigo,
            fontFamily: 'Roboto',
            scaffoldBackgroundColor: const Color(0xFFF5F5FA),
          ),
          home: const StudentProfileScreen(),
        );
      },
    );
  }
}
