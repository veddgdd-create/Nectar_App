import 'package:flutter/material.dart';
import 'package:nectar_ui/core/utils/colors.dart';
import 'package:nectar_ui/core/widgets/main_button.dart';
import 'package:nectar_ui/core/cart_manager.dart';
import 'package:nectar_ui/features/cart/page/checkout_screen.dart';
import 'package:nectar_ui/features/cart/page/empty_cart_checkout_screen.dart';
import 'package:nectar_ui/core/functions/naviagtion.dart';
import 'package:nectar_ui/features/error_card/error_card.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Method to handle checkout
  void goToCheckout() {
    if (CartManager.cartItems.isEmpty) {
      // Show empty cart checkout screen
      pushTo(context, EmptyCartCheckoutScreen());
    } else {
      // Go to checkout screen
      pushTo(context, CheckoutScreen());
    }
  }

  // Method to test Error Screen
  void testErrorScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ErrorCard()),
    );
  }

  void removeItem(int index) {
    setState(() {
      CartManager.removeItem(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Page Title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'My Cart',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkColor,
                    ),
                  ),
                  // Test Error Button (temporary)
                  IconButton(
                    onPressed: testErrorScreen,
                    icon: Icon(Icons.error_outline, color: Colors.red),
                    tooltip: 'Test Error Screen',
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text(
                '${CartManager.cartItems.length} items',
                style: TextStyle(fontSize: 16, color: AppColors.greyColor),
              ),
              SizedBox(height: 25),

              // Cart Items
              Expanded(
                child: CartManager.cartItems.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.shopping_cart_outlined,
                              size: 80,
                              color: AppColors.greyColor,
                            ),
                            SizedBox(height: 20),
                            Text(
                              'Your cart is empty',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                                color: AppColors.darkColor,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Go to Home and add products',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.greyColor,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: CartManager.cartItems.length,
                        itemBuilder: (context, index) {
                          final item = CartManager.cartItems[index];
                          return Column(
                            children: [
                              Container(
                                padding: EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withValues(alpha: 0.1),
                                      blurRadius: 5,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    // Product Image - Left side
                                    Container(
                                      width: 80,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        color: AppColors.accentColor,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Image.asset(
                                        item.image,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                    SizedBox(width: 15),
                                    // Product Info - Right side
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // Product Name
                                          Text(
                                            item.name,
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.darkColor,
                                            ),
                                          ),
                                          SizedBox(height: 5),
                                          // Weight
                                          Text(
                                            item.weight,
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: AppColors.greyColor,
                                            ),
                                          ),
                                          SizedBox(height: 10),
                                          // Price and Quantity Controls
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              // Price
                                              Text(
                                                '\$${item.price.toStringAsFixed(2)}',
                                                style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColors.primaryColor,
                                                ),
                                              ),
                                              // Quantity Controls
                                              Container(
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                    color: AppColors.greyColor
                                                        .withValues(alpha: 0.3),
                                                  ),
                                                ),
                                                child: Row(
                                                  children: [
                                                    // Minus Button
                                                    GestureDetector(
                                                      onTap: () {
                                                        setState(() {
                                                          if (item.quantity >
                                                              1) {
                                                            item.quantity--;
                                                          }
                                                        });
                                                      },
                                                      child: Container(
                                                        padding: EdgeInsets.all(
                                                          8,
                                                        ),
                                                        child: Icon(
                                                          Icons.remove,
                                                          size: 18,
                                                          color: AppColors
                                                              .darkColor,
                                                        ),
                                                      ),
                                                    ),
                                                    // Quantity
                                                    Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                            horizontal: 10,
                                                          ),
                                                      child: Text(
                                                        '${item.quantity}',
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 16,
                                                        ),
                                                      ),
                                                    ),
                                                    // Plus Button
                                                    GestureDetector(
                                                      onTap: () {
                                                        setState(() {
                                                          item.quantity++;
                                                        });
                                                      },
                                                      child: Container(
                                                        padding: EdgeInsets.all(
                                                          8,
                                                        ),
                                                        child: Icon(
                                                          Icons.add,
                                                          size: 18,
                                                          color: AppColors
                                                              .darkColor,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 10),
                                          // Delete Button (X)
                                          Align(
                                            alignment: Alignment.centerRight,
                                            child: GestureDetector(
                                              onTap: () {
                                                removeItem(index);
                                              },
                                              child: Icon(
                                                Icons.close,
                                                size: 24,
                                                color: Colors.red,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Divider between items
                              if (index < CartManager.cartItems.length - 1)
                                Padding(
                                  padding: EdgeInsets.symmetric(vertical: 10),
                                  child: Divider(),
                                ),
                            ],
                          );
                        },
                      ),
              ),

              // Checkout Section - Always show the button
              SizedBox(height: 10),
              // Total Price and Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Price',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.greyColor,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        '\$${CartManager.totalPrice.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                  // Go To Checkout Button
                  MainButton(
                    text: 'Go To Checkout',
                    onPressed: goToCheckout,
                    height: 55,
                    width: 160,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
