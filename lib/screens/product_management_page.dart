import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'edit_product_page.dart';

class ProductManagementPage
    extends StatelessWidget {

  const ProductManagementPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.green,

        title: const Text(
          'Kelola Produk',
        ),
      ),

      body: StreamBuilder(

        stream: FirebaseFirestore.instance
            .collection('products')
            .orderBy(
            'createdAt',
            descending: true)
            .snapshots(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {

            return const Center(
              child:
              CircularProgressIndicator(),
            );
          }

          final products =
          snapshot.data!.docs;

          return ListView.builder(

            padding:
            const EdgeInsets.all(20),

            itemCount: products.length,

            itemBuilder: (context, index) {

              final doc =
              products[index];

              final product =
              doc.data();

              return Container(

                margin:
                const EdgeInsets.only(
                  bottom: 20,
                ),

                padding:
                const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                  BorderRadius.circular(
                      25),
                ),

                child: Row(
                  children: [

                    ClipRRect(

                      borderRadius:
                      BorderRadius.circular(
                          15),

                      child: Image.network(

                        product['image'],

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

                            product['name'],

                            style:
                            const TextStyle(
                              fontSize: 18,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(
                              height: 8),

                          Text(

                            product['price'],

                            style:
                            const TextStyle(
                              color: Colors.green,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// EDIT
                    IconButton(

                      onPressed: () {

                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) =>
                            EditProductPage(

                              docId: doc.id,

                              product: product,
                            ),
                          ),
                        );
                      },

                      icon: const Icon(
                        Icons.edit,
                        color: Colors.blue,
                      ),
                    ),

                    /// DELETE
                    IconButton(

                      onPressed: () async {

                        await FirebaseFirestore
                            .instance
                            .collection(
                            'products')
                            .doc(doc.id)
                            .delete();
                      },

                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}