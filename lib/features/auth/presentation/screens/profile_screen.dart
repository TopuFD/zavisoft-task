import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task/features/auth/presentation/controller/auth_controller.dart';
import 'package:task/features/auth/presentation/screens/auth_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userController = Get.put(AuthController());
    userController.fetchUser(1);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("User Profile"),
        centerTitle: true,
        backgroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: IconButton(onPressed: (){
              Get.offAll(AuthScreen());
            }, icon: Icon(Icons.logout,color: Colors.pink,)),
          )
        ],
      ),
      body: Obx(() {
        if (userController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (userController.errorMessage.isNotEmpty) {
          return Center(
            child: Text(
              userController.errorMessage.value,
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        final data = userController.userData;

        if (data.isEmpty) {
          return const Center(child: Text("No user data available"));
        }

        final address = data['address'] ?? {};
        final geo = address['geolocation'] ?? {};
        final name = data['name'] ?? {};

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.orange.shade200,
                  child: Text(
                    "${name['firstname'] ?? ''} ${name['lastname'] ?? ''}"
                        .substring(0, 1)
                        .toUpperCase(),
                    style: const TextStyle(fontSize: 40, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  "${name['firstname'] ?? ''} ${name['lastname'] ?? ''}",
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              Center(
                child: Text(
                  "@${data['username'] ?? ''}",
                  style: TextStyle(
                      fontSize: 16, color: Colors.grey.shade600),
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                "Contact Information",
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.email),
                title: Text(data['email'] ?? ''),
              ),
              ListTile(
                leading: const Icon(Icons.phone),
                title: Text(data['phone'] ?? ''),
              ),
              const SizedBox(height: 16),

              const Text(
                "Address",
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.location_city),
                title: Text("${address['city'] ?? ''}, ${address['zipcode'] ?? ''}"),
              ),
              ListTile(
                leading: const Icon(Icons.streetview),
                title: Text(
                    "${address['street'] ?? ''}, No: ${address['number'] ?? ''}"),
              ),
              ListTile(
                leading: const Icon(Icons.map),
                title: Text(
                    "Latitude: ${geo['lat'] ?? ''}, Longitude: ${geo['long'] ?? ''}"),
              ),
            ],
          ),
        );
      }),
    );
  }
}