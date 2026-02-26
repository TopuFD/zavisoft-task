import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task/features/auth/presentation/controller/auth_controller.dart';
import 'package:task/features/auth/presentation/screens/profile_screen.dart';

class CustomSearchAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final TextEditingController? controller;
  final Function(String)? onChanged;

  CustomSearchAppBar({super.key, this.controller, this.onChanged});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  final authController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      surfaceTintColor: Colors.white,
      automaticallyImplyLeading: false,
      flexibleSpace: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Row(
            spacing: 10,
            children: [
              IconButton(
                onPressed: () {
                  Future.microtask((){
                    
                  authController.fetchUser(1);
                  });
                  Get.to(ProfileScreen());
                },
                icon: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.pink),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.person, color: Colors.pink),
                ),
              ),
              Expanded(
                child: SizedBox(
                  height: 35,
                  child: TextField(
                    controller: controller,
                    onChanged: onChanged,
                    cursorColor: Colors.orange,
                    decoration: const InputDecoration(
                      hintText: "Search in Daraz",
                      border: InputBorder.none,
                      prefixIcon: Icon(Icons.search),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(color: Colors.pink),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide(color: Colors.pink),
                      ),
                      contentPadding: EdgeInsets.symmetric(vertical: 5),
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.shopping_cart, color: Colors.pink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
