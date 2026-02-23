import 'package:flutter/material.dart';
import 'package:nectar_ui/core/utils/colors.dart';
import 'package:nectar_ui/core/widgets/main_button.dart';
import 'package:nectar_ui/features/home/pages/home_screen.dart';

class EmptyCartCheckoutScreen extends StatelessWidget {
  const EmptyCartCheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              // Empty Cart Image
              Image.asset(
                'assets/images/image 13.png',
                width: 200,
                height: 200,
              ),
              SizedBox(height: 30),
              // Oops! Text
              Text(
                'Oops! Your Cart is Empty',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkColor,
                ),
              ),
              SizedBox(height: 10),
              // Description
              Text(
                'Looks like you haven\'t added anything to your cart yet.',
                style: TextStyle(fontSize: 14, color: AppColors.greyColor),
                textAlign: TextAlign.center,
              ),
              Spacer(),
              // Go Shopping Button
              MainButton(
                text: 'Go Shopping',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                },
                height: 55,
                width: double.infinity,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
