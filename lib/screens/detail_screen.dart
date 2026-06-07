import 'package:flutter/material.dart';
import '../services/api_service.dart';

class DetailScreen extends StatelessWidget {
  final int id;

  DetailScreen({super.key, required this.id});

  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        backgroundColor: Colors.orange.shade50,
      ),
      body: FutureBuilder(
        future: apiService.getRecipe(id),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final recipe =
          snapshot.data as Map<String, dynamic>;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Hero(
                    tag: recipe['id'],
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        recipe['image'],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    recipe['name'],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Ingredients",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  ...List.generate(
                    recipe['ingredients'].length,
                        (index) => Text(
                      "• ${recipe['ingredients'][index]}",
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Instructions",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  ...List.generate(
                    recipe['instructions'].length,
                        (index) => Text(
                      "${index + 1}. ${recipe['instructions'][index]}",
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}