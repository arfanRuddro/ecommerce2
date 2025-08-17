import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';
import '../../controllers/search_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/text_styles.dart';

class SearchPage extends StatelessWidget {
  final SearchController controller = Get.put(SearchController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              onChanged: controller.updateSearchQuery,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Obx(() {
            if (controller.searchQuery.isEmpty) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Recent Searches', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  Wrap(
                    children: controller.recentSearches
                        .map((query) => Chip(
                      label: Text(query),
                      onDeleted: () => controller.recentSearches.remove(query),
                    ))
                        .toList(),
                  ),
                ],
              );
            } else {
              return Expanded(
                child: ListView.builder(
                  itemCount: controller.searchResults.length,
                  itemBuilder: (context, index) {
                    final product = controller.searchResults[index];
                    return ListTile(
                      title: Text(product.name),
                      subtitle: Text('\$${product.salePrice.toStringAsFixed(2)}'),
                    );
                  },
                ),
              );
            }
          }),
        ],
      ),
    );
  }
}