import 'package:flutter_first_project/examples/add_products.dart';
import 'package:sqflite/sqflite.dart';

class CartDb {
  static late Database database;
  final tableName ='Cart';
  Future<void> initDatabase() async {
    var databaseDirectoryPath = await getDatabasesPath();
    String filePath = '$databaseDirectoryPath/cart.db';
    database = await openDatabase(
        filePath,
        version: 1,
        onCreate:(db,version){
          db.execute('CREATE TABLE $tableName(id INTEGER PRIMARY KEY, name TEXT, price REAL)');
        }
    );
  }

  // addProduct
  Future<void> addProduct(Product product) async{
    await database.insert(tableName, product.toMap());
  }

  Future<List<Product>> getCartItems() async{
    final List<Map<String, dynamic>> maps =await database.query(tableName);

    List<Product> products =[];
    for (var map in maps){
      products.add(Product.fromMap(map));
    }
    return products;
  }


  // deleteProduct
  Future<void> deleteProduct(int id) async{
    await database.delete(tableName, where: 'id = ?',whereArgs: [id]);
  }

  // clearCart
  Future<void> clearCart() async{
    await database.delete(tableName);
  }


}

