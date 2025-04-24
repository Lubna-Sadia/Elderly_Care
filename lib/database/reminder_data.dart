import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:try1/features/reminder/notification_handler.dart';

class ReminderData {
  static final ReminderData instance = ReminderData._init();
  static Database? _database;

  ReminderData._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('reminders1.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    // Get the database path
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    // Open and create the database
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  // Database table creation
  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE reminders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        dosage TEXT,
        time TEXT,
        interval INTEGER
      )
    ''');
  }

  // Insert a reminder
  Future<int> insertReminder(Map<String, dynamic> reminder) async {
    final db = await instance.database;
    return await db.insert('reminders', reminder);
  }

  // Get all reminders
  Future<List<Map<String, dynamic>>> getReminders() async {
    final db = await instance.database;
    return await db.query('reminders');
  }

  // Delete a reminder by ID
  Future<int> deleteReminder(int id) async {
    final db = await instance.database;
    await NotificationService().cancelNotification(id);
    return await db.delete('reminders', where: 'id = ?', whereArgs: [id]);
  }

  // Update a reminder (Optional, if want to allow updates)
  Future<int> updateReminder(Map<String, dynamic> reminder, int id) async {
    final db = await instance.database;
    return await db.update(
      'reminders',
      reminder,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
