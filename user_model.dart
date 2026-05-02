class UserModel {
  final String id;
  final String phone;
  int coins;

  UserModel({
    required this.id, 
    required this.phone, 
    this.coins = 500
  });
}