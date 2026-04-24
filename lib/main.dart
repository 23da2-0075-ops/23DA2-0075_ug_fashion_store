import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ug_fashion_store/models/product.dart';
import 'package:ug_fashion_store/providers/auth_provider.dart';
import 'package:ug_fashion_store/providers/cart_provider.dart';
import 'package:ug_fashion_store/providers/wishlist_provider.dart';
import 'package:ug_fashion_store/screens/cart_screen.dart';
import 'package:ug_fashion_store/screens/checkout_screen.dart';
import 'package:ug_fashion_store/screens/home_screen.dart';
import 'package:ug_fashion_store/screens/login_screen.dart';
import 'package:ug_fashion_store/screens/payment_success_screen.dart';
import 'package:ug_fashion_store/screens/product_detail_screen.dart';
import 'package:ug_fashion_store/screens/profile_screen.dart';
import 'package:ug_fashion_store/screens/register_screen.dart';
import 'package:ug_fashion_store/screens/shop_screen.dart';
import 'package:ug_fashion_store/screens/wishlist_screen.dart';
import 'package:ug_fashion_store/utils/constants.dart';
import 'package:ug_fashion_store/widgets/custom_bottom_nav.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
      ),
      home: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          return authProvider.isLoggedIn
              ? const HomeWrapper()
              : const LoginScreen();
        },
      ),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeWrapper(),
        '/shop': (context) => const ShopScreen(),
        '/cart': (context) => const CartScreen(),
        '/checkout': (context) => const CheckoutScreen(),
        '/payment-success': (context) => const PaymentSuccessScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/wishlist': (context) => const WishlistScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/product-detail') {
          final product = settings.arguments as Product;
          return MaterialPageRoute(
            builder: (context) => ProductDetailScreen(product: product),
          );
        }
        return null;
      },
    );
  }
}

class HomeWrapper extends StatefulWidget {
  const HomeWrapper({super.key});

  @override
  State<HomeWrapper> createState() => _HomeWrapperState();
}

class _HomeWrapperState extends State<HomeWrapper> {
  int _selectedIndex = 0;

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(onNavigate: _onNavigate),
      ShopScreen(onBack: _goToHome),
      CartScreen(onBack: _goToHome),
      WishlistScreen(onBack: _goToHome),
      ProfileScreen(onBack: _goToHome),
    ];
  }

  void _onNavigate(int index) {
    setState(() => _selectedIndex = index);
  }

  void _goToHome() {
    setState(() => _selectedIndex = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        onItemTapped: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}
