import 'package:flutter/material.dart';
import 'package:flutter_application_6/model/product_model.dart';
import 'package:flutter_application_6/screens/details_screen.dart';

class ProductWidget extends StatelessWidget {
  final Product model;
  const ProductWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailsScreen(model: model)),
        );
      },
      child: Card(
        elevation: 12,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 100,
              width: 100,
              child: Image.network(model.imageUrl),
            ),
            Text(model.name),
            Text(model.price.toString()),
          ],
        ),
      ),
    );
  }
}
