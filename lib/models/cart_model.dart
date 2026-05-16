class CartModel {

  final int productId;
  final String title;
  final double price;
  final String thumbnail;
  final int qty;
  final String username;

  CartModel({
    required this.productId,
    required this.title,
    required this.price,
    required this.thumbnail,
    required this.qty,
    required this.username,
  });

  Map<String, dynamic> toMap() {

    return {
      'productId': productId,
      'title': title,
      'price': price,
      'thumbnail': thumbnail,
      'qty': qty,
      'username': username,
    };
  }

  factory CartModel.fromMap(Map data) {

    return CartModel(
      productId: data['productId'],
      title: data['title'],
      price: (data['price'] as num).toDouble(),
      thumbnail: data['thumbnail'],
      qty: data['qty'],
      username: data['username'],
    );
  }
}