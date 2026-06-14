import 'package:flutter/material.dart';
import 'package:flutter_application_6/model/product_model.dart';

class DetailsScreen extends StatelessWidget {
  final Product model;
  const DetailsScreen({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Details page"), centerTitle: true),
      body: Center(
        child: Card(
          elevation: 15,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 300,
                width: 300,
                child: Image.network(
                  model.imageUrl,
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.error),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(model.name),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(model.description),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
