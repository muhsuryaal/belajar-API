import 'package:flutter/material.dart';
import 'package:test_pi/api/api_service.dart';
import 'package:test_pi/model/product_home_model.dart';

import 'package:test_pi/screen/product_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<ProductHomeRespoonse?> _futureProductResponse;

  @override
  void initState() {
    super.initState();
    _futureProductResponse = ApiService().fetchProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("test api")),
      body: FutureBuilder(
        future: _futureProductResponse,
        builder: (context, snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.waiting:
              return const Center(child: CircularProgressIndicator());
            case ConnectionState.done:
              if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              }
              final data = snapshot.data!.data;
              print("check response ${data[0].name}");
              return ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final product = data[index];

                  return ProductCardWidget(product: product);
                },
              );
            default:
              return const SizedBox();
          }
        },
      ),
    );
  }
}
