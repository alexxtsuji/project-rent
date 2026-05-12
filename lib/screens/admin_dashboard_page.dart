import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'add_product_page.dart';
import 'product_management_page.dart';

class AdminDashboardPage
    extends StatelessWidget {

  const AdminDashboardPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.green,

        title: const Text(
          'Dashboard Admin',
        ),

        actions: [

          IconButton(

            onPressed: () {

              Navigator.push(
                context,

                MaterialPageRoute(
                  builder: (_) =>
                  const ProductManagementPage(),
                ),
              );
            },

            icon: const Icon(
              Icons.inventory_2,
            ),
          ),
        ],
      ),

      floatingActionButton:
      FloatingActionButton(

        backgroundColor:
        Colors.green,

        child: const Icon(
          Icons.add,
        ),

        onPressed: () {

          Navigator.push(
            context,

            MaterialPageRoute(
              builder: (_) =>
              const AddProductPage(),
            ),
          );
        },
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [

          /// WELCOME
          Container(
            padding: const EdgeInsets.all(25),

            decoration: BoxDecoration(
              gradient:
              const LinearGradient(
                colors: [
                  Color(0xFF16A34A),
                  Color(0xFF22C55E),
                ],
              ),

              borderRadius:
              BorderRadius.circular(30),
            ),

            child: const Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  'Selamat Datang Admin 🔥',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  'Kelola semua booking rental dengan mudah.',

                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          /// STATS
          Row(
            children: [

              Expanded(
                child: buildStat(
                  'Realtime',
                  'Online',
                  Colors.orange,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: buildStat(
                  'Firestore',
                  'Connected',
                  Colors.green,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          /// TITLE
          const Text(
            'Booking Terbaru',

            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          /// REALTIME BOOKING
          StreamBuilder(

            stream: FirebaseFirestore.instance
                .collection('bookings')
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

              final bookings =
              snapshot.data!.docs;

              return Column(

                children: bookings.map((doc) {

                  final booking =
                  doc.data();

                  return Container(

                    margin:
                    const EdgeInsets.only(
                      bottom: 20,
                    ),

                    padding:
                    const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius:
                      BorderRadius.circular(25),
                    ),

                    child: Row(
                      children: [

                        CircleAvatar(
                          radius: 28,

                          backgroundColor:
                          Colors.green
                              .withOpacity(0.1),

                          child: const Icon(
                            Icons.person,
                            color: Colors.green,
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [

                              Text(
                                booking['name'],

                                style:
                                const TextStyle(
                                  fontSize: 18,
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                booking['product'],
                              ),

                              const SizedBox(height: 5),

                              Text(
                                booking['phone'],
                                style: const TextStyle(
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),

                        IconButton(

                          onPressed: () async {

                            await FirebaseFirestore.instance
                                .collection('bookings')
                                .doc(doc.id)
                                .delete();
                          },

                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                        ),

                        PopupMenuButton<String>(

                          onSelected: (value) async {

                            await FirebaseFirestore.instance
                                .collection('bookings')
                                .doc(doc.id)
                                .update({

                              'status': value,
                            });
                          },

                          itemBuilder: (context) => [

                            const PopupMenuItem(
                              value: 'Menunggu',
                              child: Text('Menunggu'),
                            ),

                            const PopupMenuItem(
                              value: 'Diproses',
                              child: Text('Diproses'),
                            ),

                            const PopupMenuItem(
                              value: 'Selesai',
                              child: Text('Selesai'),
                            ),
                          ],

                          child: Container(

                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),

                            decoration: BoxDecoration(

                              color:
                              booking['status']
                              == 'Selesai'

                                  ? Colors.green
                                  .withOpacity(0.15)

                                  : booking['status']
                              == 'Diproses'

                                  ? Colors.blue
                                  .withOpacity(0.15)

                                  : Colors.orange
                                  .withOpacity(0.15),

                              borderRadius:
                              BorderRadius.circular(
                                  20),
                            ),

                            child: Text(

                              booking['status'],

                              style: TextStyle(

                                color:
                                booking['status']
                                == 'Selesai'

                                    ? Colors.green

                                    : booking['status']
                                == 'Diproses'

                                    ? Colors.blue

                                    : Colors.orange,

                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget buildStat(
      String title,
      String value,
      Color color,
      ) {

    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(25),
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(
            title,

            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            value,

            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}