import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditProductPage
    extends StatefulWidget {

  final String docId;
  final Map product;

  const EditProductPage({
    super.key,
    required this.docId,
    required this.product,
  });

  @override
  State<EditProductPage> createState() =>
      _EditProductPageState();
}

class _EditProductPageState
    extends State<EditProductPage> {

  late TextEditingController
  nameController;

  late TextEditingController
  priceController;

  late TextEditingController
  imageController;

  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(
          text:
          widget.product['name'],
        );

    priceController =
        TextEditingController(
          text:
          widget.product['price'],
        );

    imageController =
        TextEditingController(
          text:
          widget.product['image'],
        );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.green,

        title: const Text(
          'Edit Produk',
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [

          buildField(
            'Nama Produk',
            nameController,
          ),

          const SizedBox(height: 20),

          buildField(
            'Harga',
            priceController,
          ),

          const SizedBox(height: 20),

          buildField(
            'URL Gambar',
            imageController,
          ),

          const SizedBox(height: 40),

          SizedBox(
            height: 55,

            child: ElevatedButton(

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                Colors.green,
              ),

              onPressed: () async {

                await FirebaseFirestore
                    .instance
                    .collection('products')
                    .doc(widget.docId)
                    .update({

                  'name':
                  nameController.text,

                  'price':
                  priceController.text,

                  'image':
                  imageController.text,
                });

                Navigator.pop(context);
              },

              child: const Text(
                'Update Produk',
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
      ) {

    return TextField(
      controller: controller,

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