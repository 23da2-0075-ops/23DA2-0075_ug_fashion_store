import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ug_fashion_store/providers/auth_provider.dart';
import 'package:ug_fashion_store/providers/cart_provider.dart';
import 'package:ug_fashion_store/utils/constants.dart';

class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.paddingMd),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Success Icon
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: AppColors.white,
                      size: 60,
                    ),
                  ),
                  const SizedBox(height: AppSizes.paddingLg),
                  // Success Text
                  const Text(
                    'Payment\nSuccessful',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.success,
                    ),
                  ),
                  const SizedBox(height: AppSizes.paddingXl),
                  // Thank You Button
                  SizedBox(
                    width: double.infinity,
                    height: AppSizes.buttonHeight,
                    child: ElevatedButton(
                      onPressed: () {
                        final cartProvider =
                            Provider.of<CartProvider>(context, listen: false);
                        final authProvider =
                            Provider.of<AuthProvider>(context, listen: false);

                        // Add each cart item as an order
                        for (var item in cartProvider.items) {
                          authProvider.addOrder(
                            productName: item.product.name,
                            price: 'LKR ${item.product.price.toStringAsFixed(2)}'
                                .replaceAll('.00', ''),
                            imageUrl: item.product.imageUrl,
                          );
                        }

                        // Clear cart after adding orders
                        cartProvider.clearCart();

                        // Navigate back to home
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/home',
                          (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.info,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppSizes.radiusXl),
                        ),
                      ),
                      child: const Text(
                        AppStrings.thankYou,
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ),
      ),
    );
  }
}
