import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  final List<Map<String, String>> gridItems = const [
    {"name": "crow", "image": "assets/images/crow.png"},
    {"name": "eagle", "image": "assets/images/eagle.png"},
    {"name": "falcon", "image": "assets/images/falcon.png"},
    {"name": "hawk", "image": "assets/images/Hawk.png"},
    {"name": "ostrich", "image": "assets/images/ostrich.png"},
    {"name": "owl", "image": "assets/images/Owl.png"},
    {"name": "pigeon", "image": "assets/images/pigeon.png"},
    {"name": "robin", "image": "assets/images/Robin.png"},
    {"name": "sparrow", "image": "assets/images/sparrow.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("Grid View Screen"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: gridItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.85,
          ),
          itemBuilder: (context, index) {
            final item = gridItems[index];

            return Card(
              elevation: 5,
              shadowColor: Colors.black45,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  Expanded(
                    child: Image.asset(
                      item["image"]!,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      item["name"]!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
