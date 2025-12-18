import 'package:flutter/material.dart';
import 'map_page.dart';
import 'fav.dart';
import 'addnew.dart';
import 'profile.dart';
import 'userspage.dart';

class MainLayout extends StatefulWidget {
  final String phone;
  const MainLayout({super.key, required this.phone});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int currentIndex = 0;
  late List<Widget> pages;
  late bool isAdmin;

  @override
  void initState() {
    super.initState();

    isAdmin = widget.phone == "218900000000";

    pages = [
      OpenstreetmapScreen(),
      FavoritesPage(),
      AddPlacePage(),
      ProfilePage(phone: widget.phone),
      if (isAdmin) AdminUsersPage(), // 👮‍♂️
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Color.fromARGB(255, 4, 134, 4),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: "الرئيسية",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "المفضلة",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_location_alt),
            label: "إضافة",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "البروفايل",
          ),
          if (isAdmin)
            BottomNavigationBarItem(
              icon: Icon(Icons.admin_panel_settings),
              label: "المستخدمين",
            ),
        ],
      ),
    );
  }
}