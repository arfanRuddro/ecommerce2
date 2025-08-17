import 'package:flutter/material.dart';

class CategorySection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final bool showSeeAll;

  const CategorySection({
    super.key,
    required this.title,
    required this.children,
    this.showSeeAll = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              if (showSeeAll)
                TextButton(
                  onPressed: () {},
                  child: const Text('See all'),
                ),
            ],
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: children,
          ),
        ),
      ],
    );
  }
}