import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({Key? key}) : super(key: key);

  // ===== الاتصال =====
  Future<void> _makePhoneCall(String phone) async {
    final Uri uri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  // ===== الإيميل =====
  Future<void> _sendEmail(String email) async {
    final Uri uri = Uri(
      scheme: 'mailto',
      path: email,
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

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
            decoration: const BoxDecoration(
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
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.support_agent,
                      size: 40,
                      color: Color.fromARGB(255, 4, 134, 4),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "المساعدة والدعم",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ===== CONTENT =====
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: ListView(
                children: [
                  _buildSupportCard(
                    icon: Icons.phone,
                    title: "رقم الهاتف",
                    value: "0920430469",
                    onTap: () => _makePhoneCall("0920430469"),
                  ),
                  _buildSupportCard(
                    icon: Icons.phone_android,
                    title: "رقم بديل",
                    value: "0923456789",
                    onTap: () => _makePhoneCall("0923456789"),
                  ),
                  _buildSupportCard(
                    icon: Icons.email,
                    title: "البريد الإلكتروني",
                    value: "lollona658@gmail.com",
                    onTap: () => _sendEmail("lollona658@gmail.com"),
                  ),
                  const SizedBox(height: 25),
                  const Center(
                    child: Text(
                      "© 2025 Libya Finder",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),),
        ],
      ),
    );
  }

  // ===== CARD =====
  Widget _buildSupportCard({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor:
              const Color.fromARGB(255, 4, 134, 4).withOpacity(0.1),
          child: Icon(icon, color: const Color.fromARGB(255, 4, 134, 4)),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(value),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}