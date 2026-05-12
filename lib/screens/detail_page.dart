import 'package:flutter/material.dart';
import 'booking_page.dart';

class DetailPage extends StatelessWidget {

  final Map<String, String> product;

  const DetailPage({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: ListView(
        children: [

          /// IMAGE
          Stack(
            children: [

              Image.network(
                product['image']!,

                height: 350,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              Positioned(
                top: 50,
                left: 20,

                child: CircleAvatar(
                  backgroundColor: Colors.white,

                  child: IconButton(

                    onPressed: () {
                      Navigator.pop(context);
                    },

                    icon: const Icon(
                      Icons.arrow_back,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(25),

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                /// NAME
                Text(
                  product['name']!,

                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                /// PRICE
                Text(
                  product['price']!,

                  style: const TextStyle(
                    color: Colors.green,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                /// DESCRIPTION
                const Text(
                  'Deskripsi',

                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Peralatan outdoor berkualitas tinggi untuk menemani perjalanan dan petualanganmu dengan aman dan nyaman.',

                  style: TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 30),

                /// SPEC
                const Text(
                  'Spesifikasi',

                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                buildSpec(
                  Icons.people,
                  'Kapasitas 4 Orang',
                ),

                buildSpec(
                  Icons.water_drop,
                  'Anti Air',
                ),

                buildSpec(
                  Icons.forest,
                  'Cocok untuk Hiking',
                ),

                buildSpec(
                  Icons.shield,
                  'Material Premium',
                ),

                const SizedBox(height: 40),

                /// BUTTON
                SizedBox(
                  width: double.infinity,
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
                            20),
                      ),
                    ),

                   onPressed: () {

                    Navigator.push(
                        context,

                    MaterialPageRoute(
                        builder: (_) =>
                    BookingPage(
                        product: product,
          ),
    ),
  );
},

                    child: const Text(
                      'Lanjut Booking',

                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSpec(
      IconData icon,
      String text,
      ) {

    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 15,
      ),

      child: Row(
        children: [

          Icon(
            icon,
            color: Colors.green,
          ),

          const SizedBox(width: 15),

          Text(
            text,

            style: const TextStyle(
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}