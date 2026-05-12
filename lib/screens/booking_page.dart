import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BookingPage extends StatefulWidget {

  final Map<String, String> product;

  const BookingPage({
    super.key,
    required this.product,
  });

  @override
  State<BookingPage> createState() =>
      _BookingPageState();
}

class _BookingPageState
    extends State<BookingPage> {

  final nameController =
  TextEditingController();

  final phoneController =
  TextEditingController();

  final noteController =
  TextEditingController();

  final quantityController =
  TextEditingController(text: '1');

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Form Booking',
        ),

        backgroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [

          /// PRODUCT
          Container(
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius:
              BorderRadius.circular(20),
            ),

            child: Row(
              children: [

                ClipRRect(
                  borderRadius:
                  BorderRadius.circular(15),

                  child: Image.network(
                    widget.product['image']!,

                    width: 100,
                    height: 100,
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
                        widget.product['name']!,

                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        widget.product['price']!,

                        style: const TextStyle(
                          color: Colors.green,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          /// NAME
          buildField(
            'Nama Lengkap',
            nameController,
          ),

          const SizedBox(height: 20),

          /// PHONE
          buildField(
            'Nomor WhatsApp',
            phoneController,
          ),

          const SizedBox(height: 20),

          /// QUANTITY
          buildField(
            'Jumlah Unit',
            quantityController,
          ),

          const SizedBox(height: 20),

          /// NOTE
          buildField(
            'Catatan',
            noteController,
            maxLines: 4,
          ),

          const SizedBox(height: 40),

          /// BUTTON
          SizedBox(
            height: 60,

            child: ElevatedButton(

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                Colors.green,

                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                      18),
                ),
              ),

              onPressed: () async {

                if (nameController.text.isEmpty ||
                    phoneController.text.isEmpty) {
                  return;
                }

                await FirebaseFirestore.instance
                    .collection('bookings')
                    .add({

                  'name': nameController.text,

                  'phone': phoneController.text,

                  'product':
                  widget.product['name'],

                  'price':
                  widget.product['price'],

                  'quantity':
                  quantityController.text,

                  'note':
                  noteController.text,

                  'createdAt':
                  Timestamp.now(),

                  'status':
                  'Menunggu',
                });

                showDialog(

                  context: context,

                  builder: (_) {

                    return AlertDialog(

                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(
                            20),
                      ),

                      title: const Text(
                        'Booking Berhasil 🔥',
                      ),

                      content: const Text(
                        'Data berhasil Terkirim dan Diterima.',
                      ),

                      actions: [

                        TextButton(

                          onPressed: () {

                            Navigator.pop(context);

                            Navigator.pop(context);

                            Navigator.pop(context);
                          },

                          child: const Text(
                            'OK',
                          ),
                        ),
                      ],
                    );
                  },
                );
              },

              child: const Text(
                'Kirim Booking',

                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildField(
      String label,
      TextEditingController controller,
      {
        int maxLines = 1,
      }) {

    return TextField(
      controller: controller,
      maxLines: maxLines,

      decoration: InputDecoration(
        labelText: label,

        filled: true,
        fillColor: Colors.white,

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),

          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}