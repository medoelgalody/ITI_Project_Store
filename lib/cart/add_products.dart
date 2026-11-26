import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'cart_db.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await CartDb().initDatabase();

  runApp(
    ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MyApp(),
    ),
  );
}


// ================= PRODUCT MODEL =================

class Product {
  final int id;
  final String name;
  final double price;

  Product({
    required this.id,
    required this.name,
    required this.price,
  });

  // Map
  Product.fromMap(Map<String,dynamic>map)
  : id =map['id'],name=map['name'],price=map['price'];

  Map<String,dynamic> toMap(){
    return{'id':id,'name':name,'price':price};
  }

}


// ================= CART PROVIDER =================

class CartProvider extends ChangeNotifier {
  List<Product> _cart = [];

  Future<void> initCart() async{
    _cart = await CartDb().getCartItems();
    notifyListeners();
  }

  List<Product> get cart => _cart;

  int get cartCount => _cart.length;

  double get total {
    double sum = 0;

    for (var product in _cart) {
      sum += product.price;
    }

    return sum;
  }

  bool isInCart(Product product) {
    return _cart.any((item) => item.id == product.id);
  }


  Future<void> addToCart(Product product) async {
    if (!_cart.any((item) => item.id == product.id)) {
      _cart.add(product);
      notifyListeners();
      await CartDb().addProduct(product);
    }
  }


  Future<void> removeFromCart(Product product) async {
    _cart.remove(product);
    notifyListeners();
    await CartDb().deleteProduct(product.id);
  }

  Future<void> clearCart() async{
    _cart.clear();
    notifyListeners();
    await CartDb().clearCart();
  }
}

// ================= PRODUCTS =================

final List<Product> products = List.generate(
  10,
      (index) => Product(
    id: index + 1,
    name: 'Product ${index + 1}',
    price: (index + 1) * 10,
  ),
);

// ================= APP =================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shopping Cart',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xfffcf5fc),
        fontFamily: 'Arial',
      ),
      home: const ProductsScreen(),
    );
  }
}

// ================= PRODUCTS SCREEN =================

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  @override
  void initState() {
    Provider.of<CartProvider>(context,listen: false).initCart();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Products',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.black,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CartScreen(),
                        ),
                      );
                    },
                  ),

                  if (cart.cartCount > 0)
                    Positioned(
                      right: 5,
                      top: 5,
                      child: Container(
                        width: 17,
                        height: 17,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '${cart.cartCount}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return ProductItem(product: product);
        },
      ),
    );
  }
}

// ================= PRODUCT ITEM =================

class ProductItem extends StatelessWidget {
  final Product product;

  const ProductItem({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        final added = cart.isInCart(product);

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(
            children: [
              // Number Circle
              Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: Color(0xffeadcff),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${product.id}',
                    style: const TextStyle(
                      fontSize: 12,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Product Information
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      product.price.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              // ADD Button
              SizedBox(
                width: 60,
                height: 32,
                child: OutlinedButton(
                  onPressed: () {
                    if (!added) {
                      cart.addToCart(product);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${product.name} added to cart',
                          ),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    }
                  },
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    side: BorderSide(
                      color: added
                          ? Colors.transparent
                          : const Color(0xffe5dce8),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: added
                      ? const Icon(
                    Icons.check,
                    color: Colors.green,
                    size: 18,
                  )
                      : const Text(
                    'ADD',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ================= CART SCREEN =================

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
            size: 18,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Cart',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          return Column(
            children: [
              // Cart Items
              Expanded(
                child: cart.cart.isEmpty
                    ? const Center(
                  child: Text(
                    'Cart is empty',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                )
                    : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: cart.cart.length,
                  itemBuilder: (context, index) {
                    final product = cart.cart[index];

                    return CartItem(
                      product: product,
                    );
                  },
                ),
              ),

              // Bottom Bar
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                decoration: const BoxDecoration(
                  color: Color(0xfff7f0f7),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total: ${cart.total.toStringAsFixed(1)}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    OutlinedButton(
                      onPressed: cart.cart.isEmpty
                          ? null
                          : () {
                        cart.clearCart();
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Color(0xffdfd4e1),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        'Clear Cart',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ================= CART ITEM =================

class CartItem extends StatelessWidget {
  final Product product;

  const CartItem({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 7),
          child: Row(
            children: [
              // Number
              Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: Color(0xffeadcff),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${product.id}',
                    style: const TextStyle(
                      fontSize: 12,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Product Name & Price
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      product.price.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              // Delete
              IconButton(
                onPressed: () {
                  cart.removeFromCart(product);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '${product.name} removed from cart',
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                  size: 18,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}