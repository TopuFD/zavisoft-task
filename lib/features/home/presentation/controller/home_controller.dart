import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task/features/home/data/models/product_model.dart';
import 'package:task/features/home/data/repository/product_repository.dart';
class HomeController extends GetxController with GetSingleTickerProviderStateMixin {

  TextEditingController searchController = TextEditingController();

  final repo = ProductRepository();


  var allProduct = <ProductModel>[].obs;

  var electronics = <ProductModel>[].obs;
  var jewelery = <ProductModel>[].obs;
  var mens = <ProductModel>[].obs;

  var isLoading = true.obs;

  late ScrollController scrollController;
  late TabController tabController;

  @override
  void onInit() {
    scrollController = ScrollController();
    tabController = TabController(length: 4, vsync: this);
    fetchProducts();
    super.onInit();
  }

  Future<void> fetchProducts() async {
    isLoading(true);
    final data = await repo.getProducts();
    allProduct.assignAll(data);
    electronics.assignAll(data.where((e) => e.category == "electronics"));
    jewelery.assignAll(data.where((e) => e.category == "jewelery"));
    mens.assignAll(data.where((e) => e.category == "men's clothing"));
    isLoading(false);
  }

  @override
  Future<void> refresh() async {
    await fetchProducts();
  }
}
