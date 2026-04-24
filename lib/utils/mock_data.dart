import 'package:ug_fashion_store/models/product.dart';

class MockData {
  static final List<Product> products = [
    Product(
      id: '1',
      name: 'Oxford Classic Shirt – White',
      category: 'Tops',
      price: 3500,
      originalPrice: 4100,
      description:
          'A timeless white Oxford shirt designed for a clean, smart, and versatile look. Perfect for office, formal events, and everyday smart-casual wear.',
      imageUrl:
          'https://images.pexels.com/photos/28967487/pexels-photo-28967487.jpeg',
      sizes: ['S', 'M', 'L', 'XL', 'XXL'],
      rating: 4.5,
      reviews: 128,
      isFeatured: true,
    ),
    Product(
      id: '2',
      name: 'Classic Denim Jeans – Blue',
      category: 'Jeans',
      price: 2500,
      originalPrice: 3500,
      description:
          'Comfortable and stylish denim jeans in classic blue. Perfect for casual outings and everyday wear.',
      imageUrl:
          'https://images.pexels.com/photos/6439226/pexels-photo-6439226.jpeg',
      sizes: ['28', '30', '32', '34', '36'],
      rating: 4.3,
      reviews: 95,
      isFeatured: true,
    ),
    Product(
      id: '3',
      name: 'Graphic T-Shirt – Skull Design',
      category: 'Graphics',
      price: 1500,
      originalPrice: 2200,
      description:
          'Trendy graphic t-shirt with an eye-catching skull design. Made of high-quality cotton.',
      imageUrl:
          'https://images.pexels.com/photos/7045174/pexels-photo-7045174.jpeg',
      sizes: ['S', 'M', 'L', 'XL'],
      rating: 4.2,
      reviews: 67,
    ),
    Product(
      id: '4',
      name: 'Summer Shorts',
      category: 'Shorts & Swim',
      price: 1800,
      originalPrice: 2500,
      description: 'Lightweight and comfortable shorts perfect for summer.',
      imageUrl:
          'https://images.unsplash.com/photo-1591195853828-11db59a44f6b?w=500&h=500&fit=crop',
      sizes: ['S', 'M', 'L', 'XL'],
      rating: 4.0,
      reviews: 45,
    ),
    Product(
      id: '5',
      name: 'Navy Casual Shirt',
      category: 'Tops',
      price: 3200,
      originalPrice: 4000,
      description: 'Elegant navy casual shirt suitable for various occasions.',
      imageUrl:
          'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=500&h=500&fit=crop',
      sizes: ['S', 'M', 'L', 'XL'],
      rating: 4.4,
      reviews: 102,
    ),
    Product(
      id: '6',
      name: 'Cream Casual Shirt',
      category: 'Tops',
      price: 3000,
      originalPrice: 3800,
      description: 'Light cream colored casual shirt for a fresh look.',
      imageUrl:
          'https://images.pexels.com/photos/4295983/pexels-photo-4295983.jpeg',
      sizes: ['S', 'M', 'L', 'XL'],
      rating: 4.3,
      reviews: 87,
    ),
    Product(
      id: '7',
      name: 'Light Grey Shirt',
      category: 'Tops',
      price: 3100,
      originalPrice: 3900,
      description: 'Comfortable light grey shirt perfect for casual wear.',
      imageUrl:
          'https://images.unsplash.com/photo-1661111014885-728bd0ceb40b?q=80&w=580&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      sizes: ['S', 'M', 'L', 'XL'],
      rating: 4.1,
      reviews: 73,
    ),
    Product(
      id: '8',
      name: 'Royal Blue Shirt',
      category: 'Tops',
      price: 3300,
      originalPrice: 4100,
      description: 'Vibrant royal blue shirt for a bold look.',
      imageUrl:
          'https://images.pexels.com/photos/7752819/pexels-photo-7752819.jpeg',
      sizes: ['S', 'M', 'L', 'XL'],
      rating: 4.5,
      reviews: 114,
    ),
  ];

  static final List<String> categories = [
    'All',
    'New In',
    'Sale',
    'Tops',
    'Jeans',
    'Graphics',
    'Shorts & Swim',
  ];

  static final List<String> trendCategories = [
    'Elegant Evening',
    'Romantic Maxi',
    'Red Carpet Ready',
    'Sleek & Sophisticated',
  ];
}
