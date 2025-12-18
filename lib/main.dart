import 'package:flutter/material.dart';
import 'sqldb.dart';
import 'bottombar.dart';
import 'newaccount.dart';
import 'forgetpass.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> login() async {
    String phone = phoneController.text.trim();
    String password = passwordController.text.trim();

    if (phone.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("الرجاء تعبئة جميع الحقول")),
      );
      return;
    }

    setState(() => isLoading = true);

    // 🔹 حالة الأدمين
    if (phone == "218900000000" && password == "admin123") {
      setState(() => isLoading = false);
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => MainLayout(phone: phone),
        ),
      );
      return;
    }

    // 🔹 مستخدم عادي
    bool success = await DatabaseHelper().checkLogin(phone, password);

    setState(() => isLoading = false);

    if (success) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => MainLayout(phone: phone),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("رقم الهاتف أو كلمة المرور غير صحيحة ❌"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 60),

                // صورة
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.6),
                        spreadRadius: 4,
                        blurRadius: 15,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 70,
                    backgroundImage: AssetImage('images/IMG_3574.JPG'),
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  'LIBYA FINDER',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),

                Text(
                  'Discover Libya, One Place at a Time',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 15),
                SizedBox(
                  width: 200,
                  child: Divider(
                    color: Color.fromARGB(255, 4, 134, 4),
                    thickness: 2,
                  ),
                ),
                SizedBox(height: 20),

                // رقم الهاتف
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.phone,
                          color: Color.fromARGB(255, 4, 134, 4)),
                      hintText: "2189XXXXXXXX",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),),
                  ),
                ),

                SizedBox(height: 10),

                // كلمة المرور
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.lock,
                          color: Color.fromARGB(255, 4, 134, 4)),
                      hintText: "**********",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 10),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ForgotPasswordPage(),
                      ),
                    );
                  },
                  child: Text(
                    "نسيت كلمة السر؟",
                    style: TextStyle(
                      color: Color.fromARGB(255, 4, 134, 4),
                      decoration: TextDecoration.underline,
                      fontSize: 18,
                    ),
                  ),
                ),

                SizedBox(height: 10),

                // زر تسجيل الدخول
                SizedBox(
                  width: 280,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 4, 134, 4),
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: isLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            "تسجيل الدخول",
                            style: TextStyle(
                                fontSize: 20, color: Colors.white),
                          ),
                  ),
                ),

                SizedBox(height: 10),

                // إنشاء حساب
                SizedBox(
                  width: 280,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: Color.fromARGB(255, 4, 134, 4),
                        width: 2,
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RegisterPage(),
                        ),
                      );
                    },
                    child: Text(
                      "تسجيل حساب جديد",
                      style:
                          TextStyle(fontSize: 20, color: Colors.black),
                    ),
                  ),
                ),

                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}