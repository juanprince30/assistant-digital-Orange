class User{
  final int id;
  final String name;
  final String phone_number;
  final String email;
  final int solde;
  final int unite;

  User({ required this.id,required this.phone_number,required this.name, required this.email, required this.solde, required this.unite});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      phone_number: json['phone_number'],
      name: json['name'],
      email: json['email'],
      solde: json['solde'],
      unite: json['unite'],
    );
  }
}