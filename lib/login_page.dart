import 'package:flutter/material.dart';
import 'home_page.dart'; // เพื่อไปหน้า Home

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isChecked = false; // ตัวแปรสำหรับ Checkbox

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // พื้นหลังดำ
      appBar: AppBar(
        title: const Text("SIGN IN", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Sign In", style: TextStyle(fontSize: 36, color: Colors.white, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            // ช่อง Username แบบ Netflix (เส้นใต้)
            const TextField(
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: "Email or Username",
                labelStyle: TextStyle(color: Colors.white70),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white30)),
                focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFE50914))),
              ),
            ),
            const SizedBox(height: 20),
            // ช่อง Password
            const TextField(
              obscureText: true,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: "Password",
                labelStyle: TextStyle(color: Colors.white70),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white30)),
                focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFE50914))),
              ),
            ),
            const SizedBox(height: 20),
            // Checkbox & Remember Me
            Row(
              children: [
                Theme(
                  data: ThemeData(unselectedWidgetColor: Colors.white60), // สีขอบ Checkbox
                  child: Checkbox(
                    value: isChecked,
                    activeColor: const Color(0xFFE50914), // สีตอนติ๊ก
                    onChanged: (bool? value) {
                      setState(() { isChecked = value!; });
                    },
                  ),
                ),
                const Text("Remember Me", style: TextStyle(color: Colors.white70)),
              ],
            ),
            const SizedBox(height: 40),
            // ปุ่ม Login สีแดงเต็มกว้าง
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE50914), // แดง Netflix
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)), // โค้งนิดหน่อย
                  elevation: 5,
                ),
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomePage())),
                child: const Text("Sign In", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
            const Center(child: Text("Need help?", style: TextStyle(color: Colors.white54))),
          ],
        ),
      ),
    );
  }
}