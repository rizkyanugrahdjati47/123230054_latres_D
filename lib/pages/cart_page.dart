import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../models/cart_model.dart';
import '../services/session_service.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  List<CartModel> carts = [];

  List keys = [];

  double totalPrice = 0;

  Future<void> getCart() async {

    String username =
        await SessionService.getUsername();

    final box = Hive.box('cartBox');

    List data = box.values.toList();

    keys = box.keys.toList();

    carts = [];

    totalPrice = 0;

    for (int i = 0; i < data.length; i++) {

      CartModel item =
          CartModel.fromMap(data[i]);

      if (item.username == username) {

        carts.add(item);

        totalPrice += item.price * item.qty;
      }
    }

    setState(() {});
  }

  void deleteCart(int index) async {

    final box = Hive.box('cartBox');

    await box.delete(keys[index]);

    getCart();
  }

  @override
  void initState() {
    super.initState();

    getCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,

        title: const Text(
          "My Cart",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: carts.isEmpty

          ? const Center(
              child: Text(
                "Cart kosong",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            )

          : Column(
              children: [

                Expanded(
                  child: ListView.builder(
                    itemCount: carts.length,

                    itemBuilder: (context, index) {

                      final item = carts[index];

                      return Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 8,
                        ),

                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(20),

                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),

                        child: Row(
                          children: [

                            ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(15),

                              child: Image.network(
                                item.thumbnail,
                                width: 90,
                                height: 90,
                                fit: BoxFit.cover,
                              ),
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [

                                  Text(
                                    item.title,

                                    maxLines: 1,
                                    overflow:
                                        TextOverflow.ellipsis,

                                    style: const TextStyle(
                                      fontWeight:
                                          FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    "Qty : ${item.qty}",
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    "\$${item.price}",

                                    style: const TextStyle(
                                      color: Colors.blue,
                                      fontWeight:
                                          FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),

                                ],
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                deleteCart(index);
                              },

                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                            )

                          ],
                        ),
                      );
                    },
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(20),

                  decoration: const BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(25),
                    ),
                  ),

                  child: Column(
                    children: [

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [

                          const Text(
                            "Total Price",

                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            "\$${totalPrice.toStringAsFixed(2)}",

                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),

                        ],
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(

                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(15),
                            ),
                          ),

                          onPressed: () {

                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Checkout berhasil",
                                ),
                              ),
                            );

                          },

                          child: const Text(
                            "Checkout",

                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )

                    ],
                  ),
                )

              ],
            ),
    );
  }
}