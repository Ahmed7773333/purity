class AddExchangeRequest {
  final int userId;
  final int quantity; // Amount of Oil
  final int canQun; // Amount of Cans
  final int plasticQun; // Amount of Plastic
  final double price;

  AddExchangeRequest({
    required this.userId,
    required this.quantity,
    required this.canQun,
    required this.plasticQun,
    required this.price,
  });

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'quantity': quantity,
        'can_qun': canQun,
        'plastic_qun': plasticQun,
        'price': price,
      };
}
