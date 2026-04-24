import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF1A1A1A); // Black
  static const Color secondary = Color(0xFF26A69A); // Teal
  static const Color accent = Color(0xFFE53935); // Red

  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color darkGrey = Color(0xFF424242);
  static const Color mediumGrey = Color(0xFF757575);
  static const Color lightGrey = Color(0xFFEEEEEE);
  static const Color veryLightGrey = Color(0xFFFAFAFA);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);

  // Background
  static const Color background = Color(0xFFFAFAFA);
}

class AppSizes {
  static const double paddingXs = 4.0;
  static const double paddingSm = 8.0;
  static const double paddingMd = 16.0;
  static const double paddingLg = 24.0;
  static const double paddingXl = 32.0;

  static const double radiusSm = 4.0;
  static const double radiusMd = 8.0;
  static const double radiusLg = 12.0;
  static const double radiusXl = 16.0;

  static const double buttonHeight = 48.0;
  static const double buttonHeightSmall = 40.0;
}

class AppStrings {
  // App
  static const String appName = 'UG Fashion Store';

  // Auth
  static const String login = 'Login';
  static const String register = 'Register';
  static const String logout = 'Log Out';
  static const String signup = 'Sign Up';
  static const String email = 'Email Address';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm password';
  static const String fullName = 'Full Name';
  static const String nickname = 'Nickname';
  static const String forgotPassword = 'forgot password ?';
  static const String haveAccount = "Already have an account?";
  static const String noAccount = "Don't have an account?";
  static const String orSignInWith = 'OR SING IN WITH';
  static const String termsAgree = 'I agree to the terms and conditions';

  // Navigation
  static const String home = 'Home';
  static const String shop = 'Shop';
  static const String cart = 'Cart';
  static const String wishlist = 'Wishlist';
  static const String profile = 'Me';

  // Home
  static const String newIn = 'New In';
  static const String sale = 'Sale';
  static const String featured = 'Featured';
  static const String categories = 'Categories';

  // Products
  static const String products = 'Products';
  static const String addToCart = 'Add to cart';
  static const String buyNow = 'Buy now';
  static const String size = 'Size';
  static const String color = 'Color';
  static const String quantity = 'Quantity';
  static const String description = 'Description';
  static const String deliveryInfo = 'Delivery Info';

  // Cart
  static const String myCart = 'My Cart';
  static const String recommended = 'Recommended';
  static const String checkout = 'CHECKOUT';
  static const String subtotal = 'Subtotal';
  static const String discount = 'Discount';
  static const String shippingFee = 'Shipping Fee';
  static const String total = 'Total';
  static const String free = 'Free';

  // Checkout
  static const String deliveryDetails = 'Delivery Details';
  static const String address = 'Address';
  static const String phone = 'Phone';
  static const String selectPayment = 'Select payment method';
  static const String paymentMethod = 'Payment Method';
  static const String orderSummary = 'Order Summary';
  static const String proceedToPay = 'Proceed to Pay';
  static const String payNow = 'PAY NOW';

  // Payment
  static const String paymentSuccessful = 'Payment\nSuccessful';
  static const String thankYou = 'Thank You!';
  static const String payWithVisa = 'Pay with Visa';
  static const String payWithMastercard = 'Pay with Mastercard';

  // Profile
  static const String profileInfo = 'Profile';
  static const String photo = 'Photo';
  static const String accountInformation = 'Account information';
  static const String gender = 'Gender';
  static const String birthYear = 'Birth Year';
  static const String countryRegion = 'Country / region';
  static const String orderHistory = 'Order History';

  // Misc
  static const String shopTheLatest = 'SHOP THE LATEST';
  static const String welcomeBack = 'Welcome Back';
  static const String createAccount = 'Create Account';
  static const String availableSizes = 'Available Sizes';
  static const String getByDate = 'Get by';
  static const String daysDelivery = '1-7 Days Delivery';
}
