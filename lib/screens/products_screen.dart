import 'package:hw6/screens/details_screen.dart';
import 'package:hw6/services/api_service.dart';
import 'package:flutter/material.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Products")),
      body: FutureBuilder(
        future: ApiService().getdata(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error loading products"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          DetailsScreen(product: snapshot.data![index]),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(8),
                  color: Colors.cyan.shade300,
                  child: Column(
                    children: [
                      Image.network(snapshot.data![index].thumbnail!),

                      const SizedBox(height: 8),

                      Text(
                        snapshot.data![index].title!,
                        style: const TextStyle(fontSize: 22),
                        textAlign: TextAlign.center,
                      ),

                      Text(
                        "\$${snapshot.data![index].price}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
