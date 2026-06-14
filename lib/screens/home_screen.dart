import 'package:flutter/material.dart';
import 'package:flutter_application_6/providers/product_provider.dart';
import 'package:flutter_application_6/widgets/product_widget.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home page")),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          final products = provider.model?.products;
          if (products == null) {
            provider.getAll();
            return Center(child: CircularProgressIndicator());
          } else {
            return GridView.builder(
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemBuilder: (context, index) {
                return ProductWidget(model: products[index]);
              },
            );
          }
        },
      ),
    );
  }
}
