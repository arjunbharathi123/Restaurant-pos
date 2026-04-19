import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/models.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'restaurant.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE orders(id INTEGER PRIMARY KEY AUTOINCREMENT, itemsJson TEXT, status TEXT, timestamp TEXT)',
        );
      },
    );
  }

  Future<void> saveOrder(KitchenOrder order) async {
    final db = await database;
    await db.insert('orders', order.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<KitchenOrder>> getPendingOrders() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('orders', where: 'status = ?', whereArgs: ['Pending']);
    return List.generate(maps.length, (i) => KitchenOrder.fromMap(maps[i]));
  }

  Future<void> markAsPrepared(int id) async {
    final db = await database;
    await db.update('orders', {'status': 'Prepared'}, where: 'id = ?', whereArgs: [id]);
  }
}

// Mock Menu Data
final List<MenuItem> mockMenu = [
  MenuItem(id: '1', name: 'Khaleej Burger', category: 'Burgers', price: 10.0, image: 'assets/images/hamburger-with-french-fries.webp'),
  MenuItem(id: '2', name: 'Zinker Burger', category: 'Burgers', price: 10.0, image: 'assets/images/top-view-zinger-burger-isolated-on-transparent-background-free-png.webp'),
  MenuItem(id: '3', name: 'Vegetable Burger', category: 'Burgers', price: 7.0, image: 'assets/images/veg-burger.webp'),
  MenuItem(id: '4', name: 'Chicken Fry Biriyani', category: 'Biriyani', price: 15.0, image: 'assets/images/360_F_1841577261_k7fBmMluD091txYefMW9FQDmNMjeLrnr.webp'),
  MenuItem(id: '5', name: 'Fish Biriyani', category: 'Biriyani', price: 18.0, image: 'assets/images/fish-biryani-banner.webp'),
  MenuItem(id: '6', name: 'Mountain Dew', category: 'Drinks', price: 2.0, image: 'assets/images/600-ml-mountain-dew-soft-drink-059.webp'),
  MenuItem(id: '7', name: '7up', category: 'Drinks', price: 2.0, image: 'assets/images/7up.webp'),
  MenuItem(id: '8', name: 'Super Combo Pack', category: 'Combos', price: 25.0, image: 'assets/images/hamburger-with-french-fries.webp', addons: ['Burger', 'Fries', 'Drumstick', 'Drinks', 'Dessert']),
];
