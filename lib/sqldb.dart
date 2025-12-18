import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    String path = join(await getDatabasesPath(), 'libya_finder.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE IF NOT EXISTS users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            full_name TEXT NOT NULL,
            phone TEXT NOT NULL UNIQUE,
            password TEXT NOT NULL,
            join_data TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // 🔹 تحويل كلمة المرور إلى hash قبل التخزين
  String hashPassword(String password) {
    return sha256.convert(utf8.encode(password)).toString();
  }

  // ====== INSERT USER ======
  Future<int> insertUser(String fullName, String phone, String password) async {
    final db = await database;
    String today = DateTime.now().toIso8601String().split('T')[0];
    int id = await db.insert('users', {
      'full_name': fullName,
      'phone': phone,
      'password': hashPassword(password),
      'join_data': today,
    });
    print("تم تسجيل المستخدم برقم id: $id");
    return id;
  }

  // ====== DELETE USER ======
Future<int> deleteUser(int id) async {
  final db = await database;
  return await db.delete(
    'users',
    where: 'id = ?',
    whereArgs: [id],
  );
}

// ====== UPDATE USER ======
Future<int> updateUser(
  int id,
  String fullName,
  String phone,
) async {
  final db = await database;
  return await db.update(
    'users',
    {
      'full_name': fullName,
      'phone': phone,
    },
    where: 'id = ?',
    whereArgs: [id],
  );
}

  // ====== CHECK LOGIN ======
  Future<bool> checkLogin(String phone, String password) async {
    final db = await database;
    String hashedPassword = hashPassword(password);
    final res = await db.query(
      'users',
      where: 'phone = ? AND password = ?',
      whereArgs: [phone, hashedPassword],
    );
    return res.isNotEmpty;
  }
}