import 'package:flutter/material.dart';
import 'package:nectar_ui/core/utils/colors.dart';
import 'package:nectar_ui/core/widgets/main_button.dart';
import 'package:nectar_ui/features/home/models/product_model.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key, required this.onApply});

  final Function(List<ProductModel>) onApply;

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String? selectedProduct;
  String? selectedBrand;

  // Brands list
  final List<String> brands = [
    'Apple',
    'Banana',
    'Fresh Fruits',
    'Organic',
    'American Garden',
    'Tree Top',
  ];

  // Products list from the model
  final List<String> products = [
    'Apple',
    'Banana',
    'Orange',
    'Grapes',
    'Mango',
    'Mayonnaise',
    'Egg Noodle',
    'Juice',
    'Detergent',
    'Soft Drink',
    'Water',
    'Snacks',
    'Chips',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Filter'),
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Selection
            Text(
              'Product',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.darkColor,
              ),
            ),
            SizedBox(height: 15),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: products.map((product) {
                final isSelected = selectedProduct == product;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedProduct = isSelected ? null : product;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primaryColor
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primaryColor
                            : AppColors.greyColor,
                      ),
                    ),
                    child: Text(
                      product,
                      style: TextStyle(
                        color: isSelected ? Colors.white : AppColors.darkColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 30),

            // Brand Selection
            Text(
              'Brand',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.darkColor,
              ),
            ),
            SizedBox(height: 15),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: brands.map((brand) {
                final isSelected = selectedBrand == brand;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedBrand = isSelected ? null : brand;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primaryColor
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primaryColor
                            : AppColors.greyColor,
                      ),
                    ),
                    child: Text(
                      brand,
                      style: TextStyle(
                        color: isSelected ? Colors.white : AppColors.darkColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 50),

            // Apply Filter Button
            MainButton(
              text: 'Apply Filter',
              onPressed: () {
                // Filter products based on selection
                List<ProductModel> filteredProducts = [];

                for (var product in [...exProducts, ...offerProducts]) {
                  bool productMatch =
                      selectedProduct == null ||
                      product.name == selectedProduct;
                  bool brandMatch = selectedBrand == null;

                  if (productMatch && brandMatch) {
                    filteredProducts.add(product);
                  }
                }

                widget.onApply(filteredProducts);
                Navigator.pop(context);
              },
              height: 55,
              width: double.infinity,
            ),
          ],
        ),
      ),
    );
  }
}
