import 'package:flutter/material.dart';
import 'sqldb.dart';

class AdminUsersPage extends StatefulWidget {
  @override
  _AdminUsersPageState createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends State<AdminUsersPage> {
  List<Map<String, dynamic>> users = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  Future<void> loadUsers() async {
    final db = DatabaseHelper();
    final database = await db.database;

    final res = await database.query('users', orderBy: 'id DESC');

    setState(() {
      users = res;
      isLoading = false;
    });
  }

  // ===== DELETE =====
  Future<void> deleteUser(int id) async {
    await DatabaseHelper().deleteUser(id);
    loadUsers();
  }

  // ===== EDIT =====
  void editUserDialog(Map<String, dynamic> user) {
    final nameController =
        TextEditingController(text: user['full_name']);
    final phoneController =
        TextEditingController(text: user['phone']);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("تعديل المستخدم"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "الاسم"),
            ),
            TextField(
              controller: phoneController,
              decoration: InputDecoration(labelText: "رقم الهاتف"),
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
        actions: [
          TextButton(
            child: Text("إلغاء"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromARGB(255, 4, 134, 4),
            ),
            child: Text("حفظ"),
            onPressed: () async {
              await DatabaseHelper().updateUser(
                user['id'],
                nameController.text.trim(),
                phoneController.text.trim(),
              );
              Navigator.pop(context);
              loadUsers();
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("إدارة المستخدمين", style: TextStyle(color: Colors.white),),
        backgroundColor: Color.fromARGB(255, 4, 134, 4),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Card(
                  margin:
                      EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor:
                          Color.fromARGB(255, 4, 134, 4),
                      child: Text(
                        user['full_name'][0],
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Text(user['full_name']),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("📞 ${user['phone']}"),
                        Text("📅 ${user['join_data']}"),
                      ],
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'edit') {
                          editUserDialog(user);
                        } else if (value == 'delete') {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text("تأكيد الحذف"),
                              content:
                                  Text("هل أنت متأكد من حذف المستخدم؟"),actions: [
                                TextButton(
                                  child: Text("إلغاء"),
                                  onPressed: () =>
                                      Navigator.pop(context),
                                ),
                                TextButton(
                                  child: Text(
                                    "حذف",
                                    style: TextStyle(color: Colors.red),
                                  ),
                                  onPressed: () async {
                                    Navigator.pop(context);
                                    await deleteUser(user['id']);
                                  },
                                ),
                              ],
                            ),
                          );
                        }
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'edit',
                          child: Text("تعديل"),
                        ),
                        PopupMenuItem(
                          value: 'delete',
                          child: Text("حذف"),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}