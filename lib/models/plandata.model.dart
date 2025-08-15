class Plan {
  final int id;
  final String name;
  final String size;
  final String price;
  final String validity;
  final String description;

  Plan({
    required this.id,
    required this.name,
    required this.size,
    required this.price,
    required this.validity,
    required this.description,
  });

  factory Plan.fromJson(Map<String, dynamic> json) {
    return Plan(
      id: json['id'],
      name: json['name'],
      size: json['size'],
      price: json['price'],
      validity: json['validity'],
      description: json['description'],
    );
  }
}
