// ============================================================
// L02 · Lab ส่วนที่ 1 — OOP ใน Dart (L02/week02_oop.dart)
// ชื่อ-สกุล: Piyawat ketkeaw  รหัสนักศึกษา: 2313110948
// ============================================================
//
// รันใน terminal ของ VS Code (โฟลเดอร์นอกสุดของ repo):
//   PS C:\src\projects\ite439-labs-<2313110948>> dart run L02\week02_oop.dart
// เครื่องรันไม่ได้: ทำบน https://dartpad.dev แล้วคัดลอกโค้ดทั้งไฟล์กลับมาวางที่นี่ก่อน commit
// ผ่านแต่ละข้อ commit ทันที เช่น  git commit -m "L02: ทำข้อ 1 เสร็จ"
// ข้อ 1-4 เป็น Core (ทุกคนต้องทำ)  ข้อ 5 เป็น Stretch
//
// ห้ามแก้ main() — อาจารย์ใช้ผลลัพธ์จากตรงนี้ตรวจ

void main() {
  print('--- ข้อ 1 ---');
  final mouse = Product(id: 'p1', name: 'เมาส์ไร้สาย', price: 590);
  print(mouse);
  // ควรได้: Product(p1) เมาส์ไร้สาย 590.00 บาท

  print('--- ข้อ 2 ---');
  final laptop = Product(id: 'p2', name: 'แล็ปท็อป', price: 32900, stock: 3);
  print(laptop.isInStock);        // true
  print(mouse.isInStock);         // false  (stock ไม่ได้ใส่ ค่าเริ่มต้นคือ 0)
  print(laptop.priceWithVat);     // 35203.00

  print('--- ข้อ 3 ---');
  final book = Book(
    id: 'b1',
    name: 'เรียน Flutter ใน 14 สัปดาห์',
    price: 450,
    stock: 10,
    author: 'สมชาย',
    pages: 280,
  );
  print(book);
  // ควรได้: Book(b1) เรียน Flutter ใน 14 สัปดาห์ 450.00 บาท โดย สมชาย 280 หน้า
  print(book.isInStock);       // true  (สืบทอดมาจาก Product)

  print('--- ข้อ 4 ---');
  final cart = <Product>[mouse, laptop, book];
  for (final item in cart) {
    print('${item.name} → ${item.shippingLabel()}');
  }
  // ควรได้:
  // เมาส์ไร้สาย → ค่าส่ง 50 บาท
  // แล็ปท็อป → ส่งฟรี
  // เรียน Flutter ใน 14 สัปดาห์ → ส่งฟรีทุกกรณี (หนังสือ)

  print('--- ข้อ 5 (Stretch) ---');
  print(totalPrice(cart));        // 33940.00
}

// ------------------------------------------------------------
// ข้อ 1 — สร้าง class Product
//
// ต้องมี field: id (String), name (String), price (double), stock (int)
// constructor ใช้ named parameter ทั้งหมด
//   - id, name, price เป็น required
//   - stock ไม่ required ค่าเริ่มต้นเป็น 0
// override toString() ให้คืนข้อความรูปแบบนี้
//   Product(p1) เมาส์ไร้สาย 590.00 บาท
//
// ใบ้: ราคาทศนิยม 2 ตำแหน่งใช้ price.toStringAsFixed(2)
//      ใส่ค่าตัวแปรในข้อความด้วย $ แบบที่เรียนไปสัปดาห์ที่แล้ว
// ------------------------------------------------------------
class Product {
  // TODO: ประกาศ field ทั้ง 4 ตัว (ใช้ final)
  final String id;
  final String name;
  final double price;
  final int stock;

  // TODO: เขียน constructor แบบ named parameter
  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  });

  // ------------------------------------------------------------
  // ข้อ 2 — getter 2 ตัว
  //
  // isInStock      คืน true เมื่อ stock มากกว่า 0
  // priceWithVat   คืนราคารวม VAT 7% เป็น String ทศนิยม 2 ตำแหน่ง
  //
  // ใบ้: getter เขียนว่า  bool get isInStock => ...;
  //      ไม่มีวงเล็บ และเรียกใช้โดยไม่ต้องใส่ ()
  // ------------------------------------------------------------
  // TODO: เขียน getter isInStock
  bool get isInStock => stock > 0;

  // TODO: เขียน getter priceWithVat
  String get priceWithVat => (price * 1.07).toStringAsFixed(2);

  // ------------------------------------------------------------
  // ข้อ 4 — method shippingLabel()
  //
  // คืนข้อความตามเงื่อนไข
  //   ราคาตั้งแต่ 1000 ขึ้นไป  → 'ส่งฟรี'
  //   ราคาต่ำกว่า 1000         → 'ค่าส่ง 50 บาท'
  //
  // ข้อนี้จะถูก override ใน class Book ด้วย ดูข้อ 3 ประกอบ
  // ------------------------------------------------------------
  // TODO: เขียน method shippingLabel()
  String shippingLabel() {
    return price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50 บาท';
  }

  // TODO: override toString()
  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';
}

// ------------------------------------------------------------
// ข้อ 3 — สืบทอด: class Book extends Product
//
// เพิ่ม field: author (String), pages (int)
// constructor ต้องส่งค่า id, name, price, stock ต่อให้ Product ด้วย super
// override toString() ให้คืน
//   Book(b1) เรียน Flutter ใน 14 สัปดาห์ 450.00 บาท โดย สมชาย 280 หน้า
// override shippingLabel() ให้คืน 'ส่งฟรีทุกกรณี (หนังสือ)' เสมอ
//
// ใบ้: super.toString() เรียกของแม่มาใช้ต่อได้ แต่ข้อนี้เขียนใหม่ทั้งบรรทัดก็ได้
//      constructor เขียนแบบนี้
//        Book({required super.id, required super.name, ... , required this.author, ...});
// ------------------------------------------------------------
class Book extends Product {
  final String author;
  final int pages;

  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author,
    required this.pages,
  });

  @override
  String toString() =>
      'Book($id) $name ${price.toStringAsFixed(2)} บาท โดย $author $pages หน้า';

  @override
  String shippingLabel() => 'ส่งฟรีทุกกรณี (หนังสือ)';
}

// ------------------------------------------------------------
// ข้อ 5 (Stretch) — ฟังก์ชันนอก class
//
// รับ List<Product> คืนราคารวมทั้งหมดเป็น String ทศนิยม 2 ตำแหน่ง
//
// ใบ้: สร้างตัวแปร double total = 0; แล้ววน for (final item in items)
//      บวก item.price ทีละชิ้น (แบบลูปในสไลด์ 18–19)
//      หรือใช้ map + reduce ที่เรียนไปสัปดาห์ที่แล้วก็ได้
//      ไม่ต้องคิด VAT · ระวัง: var total = 0; จะเป็น int แล้วบวก double ไม่ได้
// ------------------------------------------------------------
String totalPrice(List<Product> items) {
  double total = 0;
  for (final item in items) {
    total += item.price;
  }
  return total.toStringAsFixed(2);
}