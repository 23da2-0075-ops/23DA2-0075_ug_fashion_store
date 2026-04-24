import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ug_fashion_store/models/product.dart';
import 'package:ug_fashion_store/providers/cart_provider.dart';
import 'package:ug_fashion_store/providers/wishlist_provider.dart';
import 'package:ug_fashion_store/utils/constants.dart';

class HomeScreen extends StatefulWidget {
  final Function(int) onNavigate;

  const HomeScreen({
    super.key,
    required this.onNavigate,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Top Promotional Banner - Black
            Container(
              width: double.infinity,
              color: AppColors.primary,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMd,
                vertical: 12,
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'LAST DAY!',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Get \$20 off \$99+ Orders! Use code:\nUGFS20',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            // 2. Header with App Title
            Container(
              width: double.infinity,
              color: AppColors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMd,
                vertical: 16,
              ),
              child: const Text(
                'UG Fashion Store',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),

            // 3. Category Navigation - Horizontal Scrollable
            Container(
              width: double.infinity,
              color: AppColors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMd,
                vertical: 8,
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _CategoryTab(
                      'WOMEN',
                      onTap: () => widget.onNavigate(1),
                    ),
                    const SizedBox(width: 24),
                    _CategoryTab(
                      'PLUS+CURVE',
                      onTap: () => widget.onNavigate(1),
                    ),
                    const SizedBox(width: 24),
                    _CategoryTab(
                      'MAN',
                      onTap: () => widget.onNavigate(1),
                    ),
                    const SizedBox(width: 24),
                    _CategoryTab(
                      'SPORT',
                      onTap: () => widget.onNavigate(1),
                    ),
                    const SizedBox(width: 24),
                    _CategoryTab(
                      'KIDS',
                      onTap: () => widget.onNavigate(1),
                    ),
                    const SizedBox(width: 24),
                    _CategoryTab(
                      'BEAUTY',
                      onTap: () => widget.onNavigate(1),
                    ),
                  ],
                ),
              ),
            ),

            // Divider
            Container(
              height: 1,
              color: AppColors.lightGrey,
              margin: const EdgeInsets.symmetric(vertical: 8),
            ),

            // 4. Search Bar
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMd,
                vertical: 12,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(color: AppColors.mediumGrey),
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search, color: AppColors.mediumGrey),
                    suffixIcon: Icon(Icons.mic, color: AppColors.mediumGrey),
                    contentPadding: EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ),

            // 5. Second Promotional Banner - Black with right alignment
            Container(
              width: double.infinity,
              color: AppColors.primary,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.paddingMd,
                vertical: 14,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Get \$20 off \$99+ Orders! Use code:',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 11,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'UGFS20',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'T&Cs Apply',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                  const Text(
                    'SHOP NOW >',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // 6. Banner Carousel with Multiple Images
            Padding(
              padding: const EdgeInsets.all(AppSizes.paddingMd),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      height: 220,
                      child: PageView(
                        controller: _pageController,
                        onPageChanged: (index) {
                          setState(() {
                            _currentPage = index;
                          });
                        },
                        children: [
                          // First Banner Image
                          _BannerImage(
                            imageUrl:
                                'https://images.pexels.com/photos/3661622/pexels-photo-3661622.jpeg?w=1200&h=600&fit=crop',
                            title: 'NEW SPRING\nCOLLECTION',
                            subtitle: 'Fresh Styles for the Season',
                          ),
                          // Second Banner Image
                          _BannerImage(
                            imageUrl:
                                'https://images.pexels.com/photos/27100526/pexels-photo-27100526.jpeg?w=1200&h=600&fit=crop',
                            title: 'SUMMER\nVIBES',
                            subtitle: 'Trending Now',
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Page Indicator Dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      2,
                      (index) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _currentPage == index ? 12 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? AppColors.primary
                              : AppColors.lightGrey,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 7. The Trend Report Section
            Padding(
              padding: const EdgeInsets.all(AppSizes.paddingMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'THE TREND REPORT',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: AppSizes.paddingMd),
                  // Trend Cards Grid
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: AppSizes.paddingMd,
                    mainAxisSpacing: AppSizes.paddingMd,
                    childAspectRatio: 0.65,
                    children: [
                      _TrendCard(
                        imageUrl:
                            'https://images.pexels.com/photos/27130041/pexels-photo-27130041.jpeg?w=500&h=700&fit=crop',
                        label: 'New',
                        productName: 'Men\'s Signature Double-Breasted Blazer',
                        category: 'New Arrivals / Formal Wear',
                        price: 'LKR 18,500.00',
                        description: 'Elevate your formal wardrobe with our "New" collection\'s centerpiece. This sharp, double-breasted blazer in deep obsidian black features a refined slim-fit silhouette, classic peak lapels, and a six-button arrangement. Crafted from a premium breathable blend, it\'s designed to keep you looking crisp from boardroom meetings to evening galas.',
                        features: [
                          'Premium wool-blend fabric',
                          'Functional flap pockets',
                          'Sleek double-vented back',
                          'Polished button detailing',
                        ],
                      ),
                      _TrendCard(
                        imageUrl:
                            'https://images.pexels.com/photos/10083655/pexels-photo-10083655.jpeg?w=500&h=700&fit=crop',
                        label: 'Everyday',
                        productName: 'Women\'s Comfort Flex Jeans',
                        category: 'Casual / Everyday Wear',
                        price: 'LKR 4,200.00',
                        description: 'Effortlessly stylish and incredibly comfortable, these flex jeans are your new everyday essential. Featuring a perfectly balanced fit with stretch technology, they move with you throughout the day. The classic medium blue wash pairs with any top, making them the ultimate wardrobe staple for casual outings, shopping, or relaxed weekends.',
                        features: [
                          'Premium stretch denim',
                          '5-pocket styling',
                          'Comfortable all-day fit',
                          'Easy-care fabric',
                        ],
                      ),
                      _TrendCard(
                        imageUrl:
                            'https://images.pexels.com/photos/29627095/pexels-photo-29627095.jpeg?w=500&h=700&fit=crop',
                        label: 'Night Out',
                        productName: 'Emerald Evening Midi Dress',
                        category: 'Party / Night Wear',
                        price: 'LKR 6,800.00',
                        description: 'Make a stunning entrance with our Emerald Evening Midi Dress. This sophisticated piece features elegant draping and a flattering silhouette perfect for nights out, cocktail parties, and special occasions. The rich emerald green color adds a touch of luxury, while the midi length keeps it refined. Pair with heels and statement jewelry for a complete look.',
                        features: [
                          'Premium crepe fabric',
                          'Elegant draping',
                          'Midi length',
                          'Easy to style',
                        ],
                      ),
                      _TrendCard(
                        imageUrl:
                            'https://images.pexels.com/photos/31153099/pexels-photo-31153099.png?w=500&h=700&fit=crop',
                        label: 'Essentials',
                        productName: 'Classic White V-Neck Tee',
                        category: 'Basics / Essentials',
                        price: 'LKR 1,200.00',
                        description: 'Every wardrobe needs a reliable classic white v-neck tee. This essential piece is crafted from premium soft cotton for maximum comfort. The flattering v-neck complements any body type, and the versatile white color goes with everything. Perfect for layering, pairing with jeans, or wearing solo—it\'s the foundation of great style.',
                        features: [
                          '100% premium cotton',
                          'Perfect v-neck cut',
                          'Pre-shrunk fabric',
                          'Versatile white color',
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _CategoryTab extends StatelessWidget {
  final String label;
  final bool isHighlight;
  final VoidCallback onTap;

  const _CategoryTab(
    this.label, {
    this.isHighlight = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isHighlight ? AppColors.accent : AppColors.primary,
          ),
        ),
      ),
    );
  }
}

class _BannerImage extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;

  const _BannerImage({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image
        Image.network(
          imageUrl,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              color: AppColors.lightGrey,
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: AppColors.primary,
              child: const Center(
                child: Icon(
                  Icons.image_not_supported,
                  color: AppColors.white,
                  size: 40,
                ),
              ),
            );
          },
        ),
        // Gradient Overlay
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerRight,
              end: Alignment.centerLeft,
              colors: [
                Colors.transparent,
                AppColors.black.withOpacity(0.35),
              ],
            ),
          ),
        ),
        // Content
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'SHOP NOW',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TrendCard extends StatefulWidget {
  final String imageUrl;
  final String label;
  final String? price;
  final String? productName;
  final String? category;
  final String? description;
  final List<String>? features;

  const _TrendCard({
    required this.imageUrl,
    required this.label,
    this.price,
    this.productName,
    this.category,
    this.description,
    this.features,
  });

  @override
  State<_TrendCard> createState() => _TrendCardState();
}

class _TrendCardState extends State<_TrendCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.productName != null && widget.productName!.isNotEmpty) {
          // Navigate to product detail page with product info
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => _ProductDetailsPage(
                productName: widget.productName!,
                category: widget.category ?? '',
                price: widget.price ?? '',
                imageUrl: widget.imageUrl,
                description: widget.description ?? '',
                features: widget.features ?? [],
              ),
            ),
          );
        } else {
          // Navigate to default product detail screen
          Navigator.pushNamed(context, '/product-detail');
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.network(
                    widget.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: AppColors.lightGrey,
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.lightGrey,
                        child: const Center(
                          child: Icon(
                            Icons.image_not_supported,
                            color: AppColors.mediumGrey,
                            size: 30,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Like Button
                Positioned(
                  top: 8,
                  right: 8,
                  child: Consumer<WishlistProvider>(
                    builder: (context, wishlistProvider, _) {
                      // Create a temporary product from trend card data
                      final tempProduct = Product(
                        id: widget.label,
                        name: widget.productName ?? widget.label,
                        category: widget.category ?? 'Trend',
                        price: double.tryParse(
                              widget.price?.replaceAll('LKR ', '').replaceAll(',', '') ?? '0',
                            ) ??
                            0,
                        originalPrice:
                            double.tryParse(
                              widget.price?.replaceAll('LKR ', '').replaceAll(',', '') ?? '0',
                            ) ??
                            0,
                        description: widget.description ?? '',
                        imageUrl: widget.imageUrl,
                        sizes: ['S', 'M', 'L', 'XL'],
                        rating: 4.5,
                        reviews: 100,
                      );

                      final isInWishlist =
                          wishlistProvider.isInWishlist(tempProduct);

                      return GestureDetector(
                        onTap: () {
                          wishlistProvider.toggleWishlist(tempProduct);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isInWishlist
                                    ? 'Removed from wishlist'
                                    : 'Added to wishlist',
                              ),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                              )
                            ],
                          ),
                          child: Icon(
                            isInWishlist
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: isInWishlist
                                ? AppColors.accent
                                : AppColors.mediumGrey,
                            size: 20,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Product name and price
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.label,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                    if (widget.price != null && widget.price!.isNotEmpty)
                      const SizedBox(height: 4),
                    if (widget.price != null && widget.price!.isNotEmpty)
                      Text(
                        widget.price!,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.accent,
                        ),
                      ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  // Parse price from string (e.g., "LKR 18,500.00" -> 18500.00)
                  double parsedPrice = 0;
                  if (widget.price != null && widget.price!.isNotEmpty) {
                    try {
                      final priceString = widget.price!
                          .replaceAll('LKR', '')
                          .replaceAll(',', '')
                          .trim();
                      parsedPrice = double.parse(priceString);
                    } catch (e) {
                      parsedPrice = 0;
                    }
                  }
                  
                  // Create a temporary product object for the cart
                  final tempProduct = Product(
                    id: widget.label,
                    name: widget.label,
                    price: parsedPrice,
                    originalPrice: parsedPrice * 1.35,
                    description: '',
                    imageUrl: widget.imageUrl,
                    category: '',
                    sizes: const ['S', 'M', 'L', 'XL', 'XXL'],
                    rating: 5,
                    reviews: 0,
                  );
                  
                  // Add to cart using CartProvider
                  Provider.of<CartProvider>(context, listen: false)
                      .addToCart(tempProduct, 'M');
                  
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${widget.label} added to cart!'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add_shopping_cart,
                    color: AppColors.white,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProductDetailsPage extends StatefulWidget {
  final String productName;
  final String category;
  final String price;
  final String imageUrl;
  final String description;
  final List<String> features;

  const _ProductDetailsPage({
    required this.productName,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.features,
  });

  @override
  State<_ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<_ProductDetailsPage> {
  String _selectedSize = 'M';
  final List<String> _sizes = ['S', 'M', 'L', 'XL', 'XXL'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(
            Icons.arrow_back,
            color: AppColors.primary,
          ),
        ),
        title: const Text(
          'Product Details',
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Container(
              width: double.infinity,
              height: 300,
              color: AppColors.lightGrey,
              child: widget.imageUrl.isNotEmpty
                  ? Image.network(
                      widget.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(
                            Icons.image_not_supported,
                            size: 50,
                            color: AppColors.mediumGrey,
                          ),
                        );
                      },
                    )
                  : const Center(
                      child: Icon(
                        Icons.shopping_bag,
                        size: 50,
                        color: AppColors.mediumGrey,
                      ),
                    ),
            ),

            // Product Info
            Padding(
              padding: const EdgeInsets.all(AppSizes.paddingMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name
                  Text(
                    widget.productName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Category
                  Text(
                    widget.category,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.mediumGrey,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Price
                  Row(
                    children: [
                      Text(
                        widget.price,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.accent,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'LKR 24,900',
                        style: TextStyle(
                          fontSize: 16,
                          decoration: TextDecoration.lineThrough,
                          color: AppColors.mediumGrey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Available Sizes
                  const Text(
                    'Available Sizes',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    children: _sizes.map((size) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedSize = size;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: _selectedSize == size
                                ? AppColors.primary
                                : AppColors.lightGrey,
                            border: Border.all(
                              color: _selectedSize == size
                                  ? AppColors.primary
                                  : AppColors.mediumGrey,
                            ),
                          ),
                          child: Text(
                            size,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: _selectedSize == size
                                  ? AppColors.white
                                  : AppColors.primary,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  // Description
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.description,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.primary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Key Features
                  if (widget.features.isNotEmpty) ...[
                    const Text(
                      'Key Features',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: widget.features.map((feature) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(right: 8, top: 4),
                                child: Icon(
                                  Icons.check_circle,
                                  size: 16,
                                  color: AppColors.accent,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  feature,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // Delivery Info
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Delivery Info',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '• Delivery within 2–4 working days',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.primary,
                          ),
                        ),
                        Text(
                          '• Cash on Delivery available',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.primary,
                          ),
                        ),
                        Text(
                          '• Easy 7-day return policy',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            // Parse price from string (e.g., "LKR 18,500.00" -> 18500.00)
                            double parsedPrice = 0;
                            if (widget.price != null && widget.price!.isNotEmpty) {
                              try {
                                final priceString = widget.price!
                                    .replaceAll('LKR', '')
                                    .replaceAll(',', '')
                                    .trim();
                                parsedPrice = double.parse(priceString);
                              } catch (e) {
                                parsedPrice = 0;
                              }
                            }
                            
                            // Create a temporary product object for the cart
                            final tempProduct = Product(
                              id: widget.productName ?? 'product',
                              name: widget.productName ?? 'Product',
                              price: parsedPrice,
                              originalPrice: parsedPrice * 1.35,
                              description: '',
                              imageUrl: widget.imageUrl,
                              category: '',
                              sizes: const ['S', 'M', 'L', 'XL', 'XXL'],
                              rating: 5,
                              reviews: 0,
                            );
                            
                            // Add to cart using CartProvider
                            Provider.of<CartProvider>(context, listen: false)
                                .addToCart(tempProduct, _selectedSize);
                            
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${widget.productName} (Size $_selectedSize) added to cart!',
                                ),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              color: const Color(0xFF7DB9B8),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Center(
                              child: Text(
                                'Add to cart',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            // Parse price from string (e.g., "LKR 18,500.00" -> 18500.00)
                            double parsedPrice = 0;
                            if (widget.price != null && widget.price!.isNotEmpty) {
                              try {
                                final priceString = widget.price!
                                    .replaceAll('LKR', '')
                                    .replaceAll(',', '')
                                    .trim();
                                parsedPrice = double.parse(priceString);
                              } catch (e) {
                                parsedPrice = 0;
                              }
                            }
                            
                            // Create a product object
                            final tempProduct = Product(
                              id: widget.productName ?? 'product',
                              name: widget.productName ?? 'Product',
                              price: parsedPrice,
                              originalPrice: parsedPrice * 1.35,
                              description: '',
                              imageUrl: widget.imageUrl,
                              category: '',
                              sizes: const ['S', 'M', 'L', 'XL', 'XXL'],
                              rating: 5,
                              reviews: 0,
                            );
                            
                            // Add to cart
                            Provider.of<CartProvider>(context, listen: false)
                                .addToCart(tempProduct, _selectedSize);
                            
                            // Navigate to checkout
                            Navigator.pushNamed(context, '/checkout');
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              color: AppColors.accent,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Center(
                              child: Text(
                                'Buy now',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
