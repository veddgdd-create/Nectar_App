import 'package:flutter/material.dart';
import 'package:nectar_ui/core/utils/colors.dart';
import 'package:nectar_ui/core/utils/text_styles.dart';
import 'package:nectar_ui/core/widgets/main_button.dart';

class ErrorCard extends StatelessWidget {
  const ErrorCard({super.key});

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
              // Error Image
              Image.asset(
                'assets/images/image 13.png',
                width: 200,
                height: 200,
              ),
              SizedBox(height: 30),
              // Oops! Text
              Text(
                'Oops!',
                style: TextStyles.titleStyle(
                  color: AppColors.darkColor,
                  fontSize: 32,
                ),
              ),
              SizedBox(height: 10),
              // Order Failed
              Text(
                'Order Failed',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkColor,
                ),
              ),
              SizedBox(height: 10),
              // Samsung
              Text(
                'Samsung',
                style: TextStyle(fontSize: 18, color: AppColors.greyColor),
              ),
              SizedBox(height: 10),
              // Try Again
              Text(
                'Something went wrong. Please try again.',
                style: TextStyle(fontSize: 14, color: AppColors.greyColor),
                textAlign: TextAlign.center,
              ),
              Spacer(),
              // Try Again Button
              MainButton(
                text: 'Please Try Again',
                onPressed: () {
                  Navigator.pop(context);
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
