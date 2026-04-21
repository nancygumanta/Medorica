class Medicine {
  final String name;
  final int qty;
  final int pack;

  const Medicine({
    required this.name,
    required this.qty,
    required this.pack,
  });
}

class Order {
  final String id;
  final String status;
  final String shop;
  final String dist;
  final String? shopName;
  final String? shopPhone;
  final String? shopAddress;
  final String? doctorName;
  final String? distName;
  final String? distPhone;
  final String? distAddress;
  final String? deliveryTime;
  final List<Medicine>? medicines;

  const Order({
    required this.id,
    required this.status,
    required this.shop,
    required this.dist,
    this.shopName,
    this.shopPhone,
    this.shopAddress,
    this.doctorName,
    this.distName,
    this.distPhone,
    this.distAddress,
    this.deliveryTime,
    this.medicines,
  });
}
