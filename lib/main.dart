import 'package:flutter/material.dart';
import 'splash_screen.dart'; // อย่าลืมสร้างไฟล์นี้ตามข้อ 2

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Stadium Hub',
      // สไตล์ Netflix: เน้นโทนดำ และสีแดง
      theme: ThemeData(
        brightness: Brightness.dark, // เปิด Dark Mode
        scaffoldBackgroundColor: Colors.black, // พื้นหลังแอปสีดำสนิท
        primaryColor: const Color(0xFFE50914), // สีแดง Netflix
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE50914),
          secondary: Colors.white,
          surface: Color(0xFF141414), // สีเทาเข้มสำหรับ Card
        ),
        useMaterial3: true,
        // ตั้งค่า Font เป็น Sans-serif ดูทันสมัย (ถ้ามี font custom ค่อยมาใส่ทีหลัง)
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(), // เริ่มต้นที่หน้า Splash
    );
  }
}
