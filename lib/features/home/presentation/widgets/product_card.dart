import 'package:flutter/material.dart';
import 'package:task/features/home/data/models/product_model.dart';


class ProductCard extends StatelessWidget {
  final ProductModel product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10)

      ),
      child: Column(children: [
        Image.network(product.image, width: 100, height: 150, fit: BoxFit.cover),
        SizedBox(height: 10,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Price", maxLines: 2,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
            Text("৳${product.price}", maxLines: 2,style: TextStyle(color: Colors.pink), overflow: TextOverflow.ellipsis),
          ],
        ),
        Text(product.description, maxLines: 3,textAlign: TextAlign.justify, overflow: TextOverflow.ellipsis)

      ],),
    );
    
    
    
    

  }
}