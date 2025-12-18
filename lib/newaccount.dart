import 'package:flutter/material.dart';
import 'sqldb.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  bool isLoading = false;

  Future<void> register() async {
    // تحقق من الحقول
    if (nameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("رجاءً عبّي كل الحقول"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // تطابق كلمة المرور
    if (passwordController.text != confirmController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("كلمة المرور غير متطابقة"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      await DatabaseHelper().insertUser(
        nameController.text.trim(),
        phoneController.text.trim(),
        passwordController.text,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("تم إنشاء الحساب بنجاح 🎉"),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );

      Future.delayed(Duration(seconds: 2), () {
        Navigator.pop(context, "success");
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("رقم الهاتف مستخدم مسبقًا"),
          backgroundColor: Colors.red,
        ),
      );
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(25),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 60),
              Text(
                "إنشاء حساب",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),

              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "الاسم الكامل",
                  hintText: "Alaa ali ahmed",
                  prefixIcon: Icon(Icons.person,
                      color: Color.fromARGB(255, 4, 134, 4)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 20),

              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "رقم الهاتف",
                  hintText: "2189XXXXXXXX",
                  prefixIcon: Icon(Icons.phone,
                      color: Color.fromARGB(255, 4, 134, 4)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 20),

              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "كلمة المرور",
                  hintText: "********",
                  prefixIcon: Icon(Icons.lock,
                      color: Color.fromARGB(255, 4, 134, 4)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 20),

              TextField(controller: confirmController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "تأكيد كلمة المرور",
                  hintText: "********",
                  prefixIcon: Icon(Icons.lock_outline,
                      color: Color.fromARGB(255, 4, 134, 4)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 40),

              SizedBox(
                width: 280,
                child: ElevatedButton(
                  onPressed: isLoading ? null : register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 4, 134, 4),
                    padding: EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: isLoading
                      ? CircularProgressIndicator(color: Colors.white)
                      : Text("إنشاء حساب",
                          style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("عندك حساب؟ "),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text(
                      "تسجيل الدخول",
                      style: TextStyle(
                        color: Color.fromARGB(255, 4, 134, 4),
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}