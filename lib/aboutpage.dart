import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 4, 134, 4),
                  Color.fromARGB(255, 66, 224, 87),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  SizedBox(height: 10),
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.location_on,
                      size: 40,
                      color: Color.fromARGB(255, 4, 134, 4),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Libya Finder",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "اكتشف ليبيا بسهولة",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ===== CONTENT =====
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: ListView(
                children: [
                  buildCard(
                    title: "عن التطبيق",
                    text:
                        "هو تطبيق مخصص لاكتشاف الأماكن داخل ليبيا"
                        "مثل المطاعم، الكافيهات، الصيدليات، المستشفيات والفنادق، "
                        "بأسلوب بسيط وسريع.",
                  ),
                  buildCard(
                    title: "هدفنا",
                    text:
                        "تسهيل الوصول للأماكن المحلية ودعمها من خلال خريطة تفاعلية "
                        "وتجربة استخدام واضحة وسلسة.",
                  ),
                  SizedBox(height: 20),
                  Center(
                    child: Text(
                      "© 2025 Libya Finder",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCard({required String title, required String text}) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 4, 134, 4),
              ),
            ),
            SizedBox(height: 10),
            Text(
              text,style: TextStyle(fontSize: 15, height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}