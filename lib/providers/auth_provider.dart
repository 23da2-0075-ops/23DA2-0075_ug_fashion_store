import 'package:flutter/material.dart';
import 'package:ug_fashion_store/models/user.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoggedIn = false;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;

  Future<void> login(String email, String password) async {
    // Simulate login delay
    await Future.delayed(const Duration(milliseconds: 500));

    _currentUser = User(
      uid: 'user_${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      fullName: 'Damith Asanka',
      nickname: 'U.G.Damith',
      phoneNumber: '070 1233210',
      address: '23/A Delduwa, Wduwa Kalutara, Western, 12560',
      gender: 'Male',
      birthYear: '1999.12.01',
      country: 'Sri Lanka',
    );
    _isLoggedIn = true;
    notifyListeners();
  }

  Future<void> register(
    String fullName,
    String email,
    String password,
    String nickname,
  ) async {
    // Simulate registration delay
    await Future.delayed(const Duration(milliseconds: 500));

    _currentUser = User(
      uid: 'user_${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      fullName: fullName,
      nickname: nickname,
    );
    _isLoggedIn = true;
    notifyListeners();
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  Future<void> updateProfile({
    required String fullName,
    required String nickname,
    String? phoneNumber,
    String? address,
    String? gender,
    String? birthYear,
    String? country,
  }) async {
    if (_currentUser != null) {
      _currentUser = User(
        uid: _currentUser!.uid,
        email: _currentUser!.email,
        fullName: fullName,
        nickname: nickname,
        phoneNumber: phoneNumber ?? _currentUser!.phoneNumber,
        address: address ?? _currentUser!.address,
        gender: gender ?? _currentUser!.gender,
        birthYear: birthYear ?? _currentUser!.birthYear,
        country: country ?? _currentUser!.country,
        profileImage: _currentUser!.profileImage,
        orders: _currentUser!.orders,
      );
      notifyListeners();
    }
  }

  void addOrder({
    required String productName,
    required String price,
    required String imageUrl,
  }) {
    if (_currentUser != null) {
      final newOrder = {
        'orderId': 'ORD_${DateTime.now().millisecondsSinceEpoch}',
        'productName': productName,
        'price': price,
        'imageUrl': imageUrl,
        'orderDate': DateTime.now().toString().split('.')[0],
        'status': 'Preparing',
      };

      final updatedOrders = [..._currentUser!.orders, newOrder];
      
      _currentUser = User(
        uid: _currentUser!.uid,
        email: _currentUser!.email,
        fullName: _currentUser!.fullName,
        nickname: _currentUser!.nickname,
        phoneNumber: _currentUser!.phoneNumber,
        address: _currentUser!.address,
        gender: _currentUser!.gender,
        birthYear: _currentUser!.birthYear,
        country: _currentUser!.country,
        profileImage: _currentUser!.profileImage,
        orders: updatedOrders,
      );
      notifyListeners();
    }
  }
}
