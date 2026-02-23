import 'package:flutter/material.dart';
import 'package:nectar_ui/core/utils/colors.dart';
import 'package:nectar_ui/core/widgets/main_button.dart';
import 'package:nectar_ui/features/home/models/product_model.dart';
import 'package:nectar_ui/features/home/widgets/product_cart.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  TextEditingController searchController = TextEditingController();
  List<ProductModel> allProducts = [];
  List<ProductModel> filteredProducts = [];
  bool isSearching = false;

  // Filter selections
  String? selectedProduct;
  String? selectedBrand;

  @override
  void initState() {
    super.initState();
    // Combine all products
    allProducts = [...exProducts, ...offerProducts];
    filteredProducts = allProducts;
  }

  void _filterProducts(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredProducts = allProducts;
        isSearching = false;
      } else {
        isSearching = true;
        filteredProducts = allProducts
            .where(
              (product) =>
                  product.name.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();
      }
    });
  }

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

  void _applyFilter() {
    setState(() {
      List<ProductModel> filtered = [];

      for (var product in allProducts) {
        bool productMatch =
            selectedProduct == null || product.name == selectedProduct;

        if (productMatch) {
          filtered.add(product);
        }
      }

      filteredProducts = filtered;
      isSearching = filtered.isEmpty;
    });
  }

  void showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.7,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Filter',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkColor,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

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
                          setModalState(() {
                            selectedProduct = isSelected ? null : product;
                          });
                          setState(() {});
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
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
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.darkColor,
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
                          setModalState(() {
                            selectedBrand = isSelected ? null : brand;
                          });
                          setState(() {});
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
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
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.darkColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: 40),

                  // Apply Filter Button
                  MainButton(
                    text: 'Apply Filter',
                    onPressed: () {
                      _applyFilter();
                      Navigator.pop(context);
                    },
                    height: 55,
                    width: double.infinity,
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Page Title
              Text(
                'Find Products',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkColor,
                ),
              ),
              SizedBox(height: 20),

              // Search Bar and Filter Button
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 55,
                      decoration: BoxDecoration(
                        color: AppColors.accentColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: TextField(
                        controller: searchController,
                        onChanged: _filterProducts,
                        decoration: InputDecoration(
                          hintText: 'Search store',
                          prefixIcon: Icon(
                            Icons.search,
                            color: AppColors.greyColor,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  GestureDetector(
                    onTap: () {
                      showFilterBottomSheet();
                    },
                    child: Container(
                      height: 55,
                      width: 55,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(Icons.tune, color: Colors.white),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25),

              // Products Grid
              Expanded(
                child: filteredProducts.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 80,
                              color: AppColors.greyColor,
                            ),
                            SizedBox(height: 20),
                            Text(
                              'Not Found',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                                color: AppColors.darkColor,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Try searching with another keyword',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.greyColor,
                              ),
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.7,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                        ),
                        itemCount: filteredProducts.length,
                        itemBuilder: (context, index) {
                          return ProductCart(model: filteredProducts[index]);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
