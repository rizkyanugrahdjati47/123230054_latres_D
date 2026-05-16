import 'package:flutter/material.dart';

import '../models/product_model.dart';
import '../services/api_service.dart';
import 'cart_page.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<ProductModel> products = [];

  bool isLoading = true;

  String errorMessage = "";

  Future<void> getProducts() async {

    try {

      products = await ApiService.getProducts();

    } catch (e) {

      errorMessage = e.toString();

      print(e);
    }

    isLoading = false;

    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Products"),

        actions: [

          IconButton(
            onPressed: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CartPage(),
                ),
              );

            },

            icon: const Icon(Icons.shopping_cart),
          )

        ],
      ),

      body: isLoading

          ? const Center(
              child: CircularProgressIndicator(),
            )

          : errorMessage.isNotEmpty

              ? Center(
                  child: Text(errorMessage),
                )

              : ListView.builder(
                  itemCount: products.length,

                  itemBuilder: (context, index) {

                    final product = products[index];

                    return Card(
                      margin: const EdgeInsets.all(10),

                      child: ListTile(

                        leading: Image.network(
                          product.thumbnail,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),

                        title: Text(product.title),

                        subtitle: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            Text(
                              "\$${product.price}",
                            ),

                            Text(
                              "Stock: ${product.stock}",
                            ),

                          ],
                        ),

                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                        ),

                        onTap: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailPage(
                                product: product,
                              ),
                            ),
                          );

                        },
                      ),
                    );
                  },
                ),
    );
  }
}