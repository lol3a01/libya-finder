import 'package:flutter/material.dart';
import 'sqldb.dart';
import 'supportpage.dart';
import 'aboutpage.dart';
import 'main.dart';

class ProfilePage extends StatefulWidget {
  final String phone;

  ProfilePage({required this.phone});

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String userName = "جارٍ التحميل...";
  String joinedDate = "جارٍ التحميل...";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final db = DatabaseHelper();
    final database = await db.database;

    final res = await database.query(
      'users',
      where: 'phone = ?',
      whereArgs: [widget.phone],
      limit: 1,
    );

    if (res.isNotEmpty) {
      setState(() {
        userName = res.first['full_name'].toString();
        joinedDate = res.first['join_data'].toString(); // ✔️ الاسم الصحيح
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 4, 134, 4),
                  Color.fromARGB(255, 66, 224, 87)
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: 20,
                  top: 80,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        userName,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        widget.phone,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "✨ أنت معنا من $joinedDate ✨",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          // ===== MENU =====
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              children: [
                buildItem(Icons.support_agent, "المساعدة والدعم",
                    onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SupportPage()),
                  );
                }),
                buildItem(Icons.info_outline, "عن التطبيق", onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => AboutPage()),
                  );
                }),
                buildItem(Icons.logout, "تسجيل الخروج", onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => MyApp()),
                    (route) => false,
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildItem(IconData icon, String text, {VoidCallback? onTap}) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: Colors.black54),
        title: Text(
          text,
          textDirection: TextDirection.rtl,
          style: TextStyle(fontSize: 18),
        ),
        trailing: Icon(Icons.arrow_back_ios, size: 18),
      ),
    );
  }
}