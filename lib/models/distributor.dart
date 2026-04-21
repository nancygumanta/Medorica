class Distributor {
  final String id;
  final String name;
  final String location;
  final String phone;
  final String image;
  final String? minOrder;
  final String? deliveryTime;
  final String? paymentTerms;
  final List<String>? products;
  final String? deliveryTerritories;
  final String? about;
  final String? email;
  final String? bankDetails;

  const Distributor({
    required this.id,
    required this.name,
    required this.location,
    required this.phone,
    required this.image,
    this.minOrder,
    this.deliveryTime,
    this.paymentTerms,
    this.products,
    this.deliveryTerritories,
    this.about,
    this.email,
    this.bankDetails,
  });
}
