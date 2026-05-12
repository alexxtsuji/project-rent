import 'package:flutter/material.dart';

import 'admin_dashboard_page.dart';

class AdminLoginPage extends StatefulWidget {
  const AdminLoginPage({super.key});

  @override
  State<AdminLoginPage> createState() =>
      _AdminLoginPageState();
}

class _AdminLoginPageState
    extends State<AdminLoginPage> {

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        decoration: const BoxDecoration(

          image: DecorationImage(
            image: NetworkImage(
              'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?q=80&w=1200&auto=format&fit=crop',
            ),

            fit: BoxFit.cover,
          ),
        ),

        child: Container(
          padding: const EdgeInsets.all(25),

          decoration: BoxDecoration(
            color:
            Colors.black.withOpacity(0.6),
          ),

          child: Center(

            child: Container(
              padding:
              const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius:
                BorderRadius.circular(30),
              ),

              child: Column(
                mainAxisSize:
                MainAxisSize.min,

                children: [

                  const Icon(
                    Icons.forest,
                    size: 80,
                    color: Colors.green,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Admin Outdoor Rental',

                    style: TextStyle(
                      fontSize: 28,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Login untuk mengelola sistem rental',
                  ),

                  const SizedBox(height: 30),

                  /// EMAIL
                  TextField(
                    controller:
                    emailController,

                    decoration:
                    InputDecoration(
                      labelText: 'Email',

                      filled: true,
                      fillColor:
                      Colors.grey.shade100,

                      border:
                      OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(
                            18),

                        borderSide:
                        BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// PASSWORD
                  TextField(
                    controller:
                    passwordController,

                    obscureText: true,

                    decoration:
                    InputDecoration(
                      labelText:
                      'Password',

                      filled: true,
                      fillColor:
                      Colors.grey.shade100,

                      border:
                      OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(
                            18),

                        borderSide:
                        BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  /// BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(

                      style:
                      ElevatedButton
                          .styleFrom(
                        backgroundColor:
                        Colors.green,

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                              18),
                        ),
                      ),

                      onPressed: () {

                        Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) =>
                            const AdminDashboardPage(),
                          ),
                        );
                      },

                      child: const Text(
                        'Login',

                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}