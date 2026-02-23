import 'package:flutter/material.dart';
import 'package:nectar_ui/core/utils/colors.dart';
import 'package:nectar_ui/core/widgets/main_button.dart';
import 'package:nectar_ui/core/functions/naviagtion.dart';
import 'package:nectar_ui/features/home/pages/home_screen.dart';

class OrderAcceptedScreen extends StatelessWidget {
  const OrderAcceptedScreen({super.key});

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
              // Success Image
              Image.asset(
                'assets/images/Group 6871.png',
                width: 200,
                height: 200,
              ),
              SizedBox(height: 30),
              // Title
              Text(
                'Your Order Has Been Accepted',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkColor,
                ),
              ),
              SizedBox(height: 15),
              // Subtitle
              Text(
                'Your items will be processed and delivered within 2-3 business days',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: AppColors.greyColor),
              ),
              Spacer(),
              // Track Order Button
              MainButton(
                text: 'Track Order',
                onPressed: () {},
                height: 55,
                width: double.infinity,
              ),
              SizedBox(height: 15),
              // Back to Home Button
              GestureDetector(
                onTap: () {
                  pushWithReplacement(context, HomeScreen());
                },
                child: Container(
                  height: 55,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border.all(color: AppColors.darkColor, width: 1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      'Back to Home',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkColor,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
