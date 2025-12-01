class User {
  final String id;
  final String email;
  final String name;
  final UserRole role;
  final String? phone;
  final String? address;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.phone,
    this.address,
  });
}

enum UserRole {
  customer,
  encargado,
  repartidor,
  admin,
  gestor
}