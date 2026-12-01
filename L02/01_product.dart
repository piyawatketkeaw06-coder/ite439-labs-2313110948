class Product {               
final String id;            
final String name;
final double price;
final int stock;

// constructor
Product({              
required this.id,
required this.name,
required this.price,
this.stock = 0,        
});

String shippingLabel() {              
// method
return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง50 บาท';
}

String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

// getter method

bool get isinstock => stock >0;
String get pricewithvat => (price * 1.07).toStringAsFixed(2);


}
class Book extends Product {
  final String author;

  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author,
  });

  @override
  String shippingLabel() => 'ส่งฟรีทุกกรณี';
}

 void main() {
final mouse = Product(id: 'p1', name: 'Mouse', price: 590);
final laptop = Product(id: 'p2', name: 'Laptop', price: 32900, stock: 5);
  print(mouse.name);
  print(laptop.price);
  print(mouse.stock);
  print(mouse);
  print(laptop.shippingLabel());

  print(mouse.isinstock);
  print(laptop.pricewithvat);

  final cart =<Product>[mouse,laptop];
  for (final item in cart){
    print('${item.name} → ${item.shippingLabel()}');
  }
}

