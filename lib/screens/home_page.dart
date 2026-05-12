import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: const Text(
          'Outdoor Rental',

          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [

          IconButton(
            onPressed: () {},

            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: Colors.black,
            ),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [

          /// HERO
          Container(
            height: 220,

            decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(30),

              image: const DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?q=80&w=1200&auto=format&fit=crop',
                ),

                fit: BoxFit.cover,
              ),
            ),

            child: Container(
              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                borderRadius:
                BorderRadius.circular(30),

                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.transparent,
                  ],

                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                ),
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                mainAxisAlignment:
                MainAxisAlignment.end,

                children: const [

                  Text(
                    'Sewa Peralatan Outdoor\nTerbaik',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Lengkapi petualanganmu dengan perlengkapan terbaik.',

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),

          /// TITLE
          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: const [

              Text(
                'Produk Populer',

                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                'Realtime',

                style: TextStyle(
                  color: Colors.green,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// REALTIME PRODUCT
          StreamBuilder(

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

              return GridView.builder(

                shrinkWrap: true,

                physics:
                const NeverScrollableScrollPhysics(),

                itemCount: products.length,

                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(

                  crossAxisCount: 2,

                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,

                  childAspectRatio: 0.72,
                ),

                itemBuilder: (context, index) {

                  final product =
                  products[index].data();

                  return GestureDetector(

                    onTap: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              DetailPage(
                                product: {
                                  'name':
                                  product['name'],

                                  'price':
                                  product['price'],

                                  'image':
                                  product['image'],
                                },
                              ),
                        ),
                      );
                    },

                    child: Container(

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius:
                        BorderRadius.circular(
                            25),
                      ),

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Expanded(

                            child: ClipRRect(

                              borderRadius:
                              const BorderRadius.vertical(
                                top:
                                Radius.circular(25),
                              ),

                              child: Image.network(

                                product['image'],

                                width: double.infinity,

                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          Padding(

                            padding:
                            const EdgeInsets.all(15),

                            child: Column(

                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [

                                Text(

                                  product['name'],

                                  style:
                                  const TextStyle(
                                    fontSize: 17,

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

                                const SizedBox(
                                    height: 15),

                                SizedBox(
                                  width:
                                  double.infinity,

                                  child:
                                  ElevatedButton(

                                    style:
                                    ElevatedButton.styleFrom(
                                      backgroundColor:
                                      Colors.green,
                                    ),

                                    onPressed: () {

                                      Navigator.push(
                                        context,

                                        MaterialPageRoute(
                                          builder: (_) =>
                                              DetailPage(
                                                product: {
                                                  'name':
                                                  product['name'],

                                                  'price':
                                                  product['price'],

                                                  'image':
                                                  product['image'],
                                                },
                                              ),
                                        ),
                                      );
                                    },

                                    child: const Text(
                                      'Booking',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}