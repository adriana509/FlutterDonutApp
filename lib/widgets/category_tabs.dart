import 'package:flutter/material.dart';
import 'package:flutter_application_6/models/product.dart';

class CategoryTabs extends StatelessWidget {
  final ProductCategory selectedCategory;
  final Function(ProductCategory) onCategorySelected;

  const CategoryTabs({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: ProductCategory.values.length,
        itemBuilder: (context, index) {
          final category = ProductCategory.values[index];
          final isSelected = category == selectedCategory;
          
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: GestureDetector(
              onTap: () => onCategorySelected(category),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected 
                    ? const Color(0xFFF7A1C4) 
                    : Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: isSelected 
                      ? const Color(0xFFF7A1C4) 
                      : Colors.grey.shade300,
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _getCategoryIcon(category),
                      size: 20,
                      color: isSelected ? Colors.white : Colors.grey.shade600,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _getCategoryName(category),
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.grey.shade600,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _getCategoryIcon(ProductCategory category) {
    switch (category) {
      case ProductCategory.donuts:
        return Icons.donut_small;
      case ProductCategory.candy:
        return Icons.cookie;
      case ProductCategory.cake:
        return Icons.cake;
      case ProductCategory.cupcake:
        return Icons.cake;
      case ProductCategory.drink:
        return Icons.coffee;
    }
  }

  String _getCategoryName(ProductCategory category) {
    switch (category) {
      case ProductCategory.donuts:
        return 'Donuts';
      case ProductCategory.candy:
        return 'Dulces';
      case ProductCategory.cake:
        return 'Pasteles';
      case ProductCategory.cupcake:
        return 'Cupcakes';
      case ProductCategory.drink:
        return 'Bebidas';
    }
  }
}
