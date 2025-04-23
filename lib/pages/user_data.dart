import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:async';

class DatabaseHelper {
  // Create a private constructor
  DatabaseHelper._privateConstructor();

  // Create a single instance of DatabaseHelper
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'profiles2.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''CREATE TABLE IF NOT EXISTS users1 (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                name TEXT NOT NULL,
                password TEXT NOT NULL,
                age TEXT,
                diseases TEXT,
                medicines TEXT,
                address TEXT,
                contacts TEXT,
                last_logged_in INTEGER DEFAULT 0
              )''');
      },
    );
  }

  // Insert user
  Future<int> insertUser(Map<String, dynamic> user) async {
    final db = await database;
    return await db.insert('users1', user);
  }

  // Check if user exists (get user)
  Future<List<Map<String, dynamic>>> getUser(
    String name,
    String password,
  ) async {
    final db = await database;

    return await db.query(
      'users1',
      where: 'name = ? AND password = ?',
      whereArgs: [name, password],
    );
  }

  // Update user entire profile
  Future<int> updateUser(int id, Map<String, dynamic> user) async {
    final db = await database;
    return await db.update('users1', user, where: 'id = ?', whereArgs: [id]);
  }

  // Update user password
  Future<int> updateUserPassword(int id, String newPassword) async {
    final db = await database;
    return await db.update(
      'users1',
      {'password': newPassword},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Update user age
  Future<int> updateUserAge(int id, String newAge) async {
    final db = await database;
    return await db.update(
      'users1',
      {'age': newAge},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Update user diseases
  Future<int> updateUserDiseases(int id, String newDiseases) async {
    final db = await database;
    return await db.update(
      'users1',
      {'diseases': newDiseases},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Update user medicines
  Future<int> updateUserMedicines(int id, String newMedicines) async {
    final db = await database;
    return await db.update(
      'users1',
      {'medicines': newMedicines},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Update user address
  Future<int> updateUserAddress(int id, String newAddress) async {
    final db = await database;
    return await db.update(
      'users1',
      {'address': newAddress},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Update user contacts
  Future<int> updateUserContacts(int id, String newContacts) async {
    final db = await database;
    return await db.update(
      'users1',
      {'contacts': newContacts},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Reset last_logged_in for all users
  Future<void> resetLastLoggedIn() async {
    final db = await database;
    await db.update('users1', {'last_logged_in': 0});
  }

  // Fetch last logged-in user (previous working one)
  Future<Map<String, dynamic>?> getLastLoggedInUser() async {
    final db = await database;
    final result = await db.query('users1', where: 'last_logged_in = 1');
    if (result.isNotEmpty) return result.first;
    return null;
  }

  //last logged in user id for updating
  Future<int?> getLastLoggedInUserId() async {
    final db = await database;
    final result = await db.query(
      'users1',
      columns: ['id'], // Fetch only the user ID
      where: 'last_logged_in = ?',
      whereArgs: [1],
    );

    if (result.isNotEmpty) {
      return result.first['id'] as int?;
    }
    return null; // Return null if no user is found
  }

  // Get user name by ID
  Future<String?> getUserName(int id) async {
    final db = await database;
    final result = await db.query(
      'users1',
      columns: ['name'],
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isNotEmpty) {
      return result.first['name'] as String?;
    }
    return null;
  }

  // Get user age by ID
  Future<String?> getUserAge(int id) async {
    final db = await database;
    final result = await db.query(
      'users1',
      columns: ['age'],
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isNotEmpty) {
      return result.first['age'] as String?;
    }
    return null;
  }

  // Get user diseases by ID
  Future<String?> getUserDiseases(int id) async {
    final db = await database;
    final result = await db.query(
      'users1',
      columns: ['diseases'],
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isNotEmpty) {
      return result.first['diseases'] as String?;
    }
    return null;
  }

  // Get user medicines by ID
  Future<String?> getUserMedicines(int id) async {
    final db = await database;
    final result = await db.query(
      'users1',
      columns: ['medicines'],
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isNotEmpty) {
      return result.first['medicines'] as String?;
    }
    return null;
  }

  // Get user address by ID
  Future<String?> getUserAddress(int id) async {
    final db = await database;
    final result = await db.query(
      'users1',
      columns: ['address'],
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isNotEmpty) {
      return result.first['address'] as String?;
    }
    return null;
  }

  // Get user contacts by ID
  Future<String?> getUserContacts(int id) async {
    final db = await database;
    final result = await db.query(
      'users1',
      columns: ['contacts'],
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result.isNotEmpty) {
      return result.first['contacts'] as String?;
    }
    return null;
  }
}
