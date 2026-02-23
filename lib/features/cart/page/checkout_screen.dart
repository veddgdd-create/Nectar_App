import 'package:flutter/material.dart';
import 'package:nectar_ui/core/utils/colors.dart';
import 'package:nectar_ui/core/widgets/main_button.dart';
import 'package:nectar_ui/core/cart_manager.dart';
import 'package:nectar_ui/features/cart/page/order_accepted_screen.dart';
import 'package:nectar_ui/core/functions/naviagtion.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  double get subtotal {
    return CartManager.cartItems.fold(
      0,
      (sum, item) => sum + (item.price * item.quantity),
    );
  }

  double get deliveryFee => 2.99;
  double get total => subtotal + deliveryFee;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Checkout',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.darkColor,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.close, color: AppColors.darkColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Delivery Section
            _buildSectionHeader('Delivery'),
            _buildMenuItem(
              icon: Icons.location_on_outlined,
              title: 'Delivery',
              subtitle: 'Home address',
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.greyColor,
              ),
              onTap: () {},
            ),
            SizedBox(height: 20),

            // Payment Section
            _buildSectionHeader('Payment'),
            _buildMenuItem(
              icon: Icons.credit_card,
              title: 'Visa',
              subtitle: '**** 4242',
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.greyColor,
              ),
              onTap: () {},
            ),
            _buildMenuItem(
              icon: Icons.local_offer_outlined,
              title: 'Promo Code',
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.greyColor,
              ),
              onTap: () {},
            ),
            SizedBox(height: 20),

            // Order Summary Section
            _buildSectionHeader('Order Summary'),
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
              child: Column(
                children: [
                  _buildSummaryRow(
                    'Subtotal',
                    '\$${subtotal.toStringAsFixed(2)}',
                  ),
                  SizedBox(height: 10),
                  _buildSummaryRow(
                    'Delivery Fee',
                    '\$${deliveryFee.toStringAsFixed(2)}',
                  ),
                  SizedBox(height: 10),
                  Divider(),
                  SizedBox(height: 10),
                  _buildSummaryRow(
                    'Total Cost',
                    '\$${total.toStringAsFixed(2)}',
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            // Terms and Conditions
            Text(
              'By placing this order you agree to our Terms and Conditions',
              style: TextStyle(fontSize: 14, color: AppColors.greyColor),
            ),
            SizedBox(height: 30),

            // Place Order Button
            MainButton(
              text: 'Place Order',
              onPressed: () {
                pushWithReplacement(context, OrderAcceptedScreen());
              },
              height: 55,
              width: double.infinity,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.darkColor,
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    String? subtitle,
    required Widget trailing,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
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
              Icon(icon, color: AppColors.primaryColor),
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.darkColor,
                      ),
                    ),
                    if (subtitle != null) ...[
                      SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.greyColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 16, color: AppColors.greyColor)),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.darkColor,
          ),
        ),
      ],
    );
  }
}
