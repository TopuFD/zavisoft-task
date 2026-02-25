import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/utils.dart';
import 'package:task/features/home/data/models/product_model.dart';
import 'package:task/features/home/presentation/controller/home_controller.dart';

// ignore: must_be_immutable
class HomeTopBody extends StatelessWidget {
  HomeTopBody({super.key});

  HomeController homeController = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Electronics",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 5,),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 10,
              children: [
                ...List.generate(homeController.electronics.length, (index) {
                  ProductModel product = homeController.electronics[index];
                  return customCard(product: product);
                }),
              ],
            ),
          ),
          SizedBox(height: 15,),

          Text(
            "Jewelery",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 5,),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 10,
              children: [
                ...List.generate(homeController.jewelery.length, (index) {
                  ProductModel product = homeController.jewelery[index];
                  return customCard(product: product);
                }),
              ],
            ),
          ),
          SizedBox(height: 15,),

          Text(
            "Mens",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 5,),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 10,
              children: [
                ...List.generate(homeController.mens.length, (index) {
                  ProductModel product = homeController.mens[index];
                  return customCard(product: product);
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget customCard({required ProductModel product}) {
    return Container(
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        spacing: 5,
        children: [
          Image.network(
            product.image,
            width: 100,
            height: 80,
            fit: BoxFit.cover,
          ),
          Text(
            "Price: ৳${product.price}",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
