import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddProductPage
    extends StatefulWidget {

  const AddProductPage({
    super.key,
  });

  @override
  State<AddProductPage> createState() =>
      _AddProductPageState();
}

class _AddProductPageState
    extends State<AddProductPage> {

  final nameController =
  TextEditingController();

  final priceController =
  TextEditingController();

  final imageController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.green,

        title: const Text(
          'Tambah Produk',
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
                    .add({

                  'name':
                  nameController.text,

                  'price':
                  priceController.text,

                  'image':
                  imageController.text,

                  'createdAt':
                  Timestamp.now(),
                });

                Navigator.pop(context);
              },

              child: const Text(
                'Tambah Produk',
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