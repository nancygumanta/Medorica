class Shop {
  final String name;
  final String address;
  final String phone;
  final String image;
  final String? description;
  final String? email;

  const Shop({
    required this.name,
    required this.address,
    required this.phone,
    required this.image,
    this.description,
    this.email,
  });
}
