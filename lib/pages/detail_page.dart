import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../models/cart_model.dart';
import '../models/product_model.dart';
import '../services/session_service.dart';

class DetailPage extends StatefulWidget {

  final ProductModel product;

  const DetailPage({
    super.key,
    required this.product,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {

  int qty = 1;

  void tambahQty() {

    if (qty < widget.product.stock) {

      qty++;

      setState(() {});
    }
  }

  void kurangQty() {

    if (qty > 1) {

      qty--;

      setState(() {});
    }
  }

  void addToCart() async {

    String username =
        await SessionService.getUsername();

    final cart = CartModel(
      productId: widget.product.id,
      title: widget.product.title,
      price: widget.product.price,
      thumbnail: widget.product.thumbnail,
      qty: qty,
      username: username,
    );

    final box = Hive.box('cartBox');

    await box.add(cart.toMap());

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Berhasil tambah cart"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text(widget.product.title),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            Center(
              child: Image.network(
                widget.product.thumbnail,
                height: 200,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              widget.product.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "\$${widget.product.price}",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 10),

            Text(widget.product.description),

            const SizedBox(height: 20),

            Text(
              "Stock: ${widget.product.stock}",
            ),

            const SizedBox(height: 30),

            Row(
              children: [

                IconButton(
                  onPressed: kurangQty,
                  icon: const Icon(Icons.remove),
                ),

                Text(
                  qty.toString(),
                  style: const TextStyle(
                    fontSize: 20,
                  ),
                ),

                IconButton(
                  onPressed: tambahQty,
                  icon: const Icon(Icons.add),
                ),

              ],
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: addToCart,
                child: const Text("Add To Cart"),
              ),
            )

          ],
        ),
      ),
    );
  }
}