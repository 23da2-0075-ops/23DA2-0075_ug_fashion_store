import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ug_fashion_store/providers/auth_provider.dart';
import 'package:ug_fashion_store/providers/cart_provider.dart';
import 'package:ug_fashion_store/utils/constants.dart';

class ProfileScreen extends StatefulWidget {
  final VoidCallback? onBack;
  
  const ProfileScreen({super.key, this.onBack});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nicknameController;
  late TextEditingController _addressController;
  late TextEditingController _genderController;
  late TextEditingController _birthYearController;
  late TextEditingController _countryController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthProvider>().currentUser;
    _nicknameController = TextEditingController(text: user?.nickname ?? '');
    _addressController = TextEditingController(text: user?.address ?? '');
    _genderController = TextEditingController(text: user?.gender ?? '');
    _birthYearController = TextEditingController(text: user?.birthYear ?? '');
    _countryController = TextEditingController(text: user?.country ?? '');
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    _addressController.dispose();
    _genderController.dispose();
    _birthYearController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    final authProvider = context.read<AuthProvider>();
    authProvider.updateProfile(
      fullName: _nicknameController.text,
      nickname: _nicknameController.text,
      address: _addressController.text,
      gender: _genderController.text,
      birthYear: _birthYearController.text,
      country: _countryController.text,
    );
    setState(() => _isEditing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 1,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () {
            if (widget.onBack != null) {
              widget.onBack!();
            } else {
              Navigator.pop(context);
            }
          },
        ),
        actions: [
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit, color: AppColors.primary),
              onPressed: () => setState(() => _isEditing = true),
            )
          else
            IconButton(
              icon: const Icon(Icons.close, color: AppColors.primary),
              onPressed: () => setState(() => _isEditing = false),
            ),
        ],
      ),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          final user = authProvider.currentUser;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSizes.paddingMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Photo Section
                Container(
                  padding: const EdgeInsets.all(AppSizes.paddingMd),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        AppStrings.photo,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.lightGrey,
                          borderRadius:
                              BorderRadius.circular(AppSizes.radiusMd),
                          border: Border.all(color: AppColors.mediumGrey),
                        ),
                        child: const Icon(
                          Icons.image_not_supported,
                          color: AppColors.mediumGrey,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSizes.paddingMd),
                // Profile Info
                Container(
                  padding: const EdgeInsets.all(AppSizes.paddingMd),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                  ),
                  child: Column(
                    children: [
                      if (_isEditing)
                        _EditableProfileRow(
                          label: AppStrings.nickname,
                          controller: _nicknameController,
                        )
                      else
                        ProfileInfoRow(
                          label: AppStrings.nickname,
                          value: user?.nickname ?? 'N/A',
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSizes.paddingMd,
                        ),
                        child: const Divider(
                          color: AppColors.lightGrey,
                        ),
                      ),
                      ProfileInfoRow(
                        label: AppStrings.accountInformation,
                        value: user?.email ?? 'N/A',
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSizes.paddingMd,
                        ),
                        child: const Divider(
                          color: AppColors.lightGrey,
                        ),
                      ),
                      if (_isEditing)
                        _EditableProfileRow(
                          label: AppStrings.address,
                          controller: _addressController,
                        )
                      else
                        ProfileInfoRow(
                          label: AppStrings.address,
                          value: user?.address ?? 'N/A',
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSizes.paddingMd,
                        ),
                        child: const Divider(
                          color: AppColors.lightGrey,
                        ),
                      ),
                      if (_isEditing)
                        _EditableProfileRow(
                          label: AppStrings.gender,
                          controller: _genderController,
                        )
                      else
                        ProfileInfoRow(
                          label: AppStrings.gender,
                          value: user?.gender ?? 'N/A',
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSizes.paddingMd,
                        ),
                        child: const Divider(
                          color: AppColors.lightGrey,
                        ),
                      ),
                      if (_isEditing)
                        _EditableProfileRow(
                          label: AppStrings.birthYear,
                          controller: _birthYearController,
                        )
                      else
                        ProfileInfoRow(
                          label: AppStrings.birthYear,
                          value: user?.birthYear ?? 'N/A',
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSizes.paddingMd,
                        ),
                        child: const Divider(
                          color: AppColors.lightGrey,
                        ),
                      ),
                      if (_isEditing)
                        _EditableProfileRow(
                          label: AppStrings.countryRegion,
                          controller: _countryController,
                        )
                      else
                        ProfileInfoRow(
                          label: AppStrings.countryRegion,
                          value: user?.country ?? 'N/A',
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSizes.paddingLg),
                // Order History Section
                const Text(
                  'My Orders',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: AppSizes.paddingMd),
                // Display orders from provider
                Consumer<AuthProvider>(
                  builder: (context, authProvider, _) {
                    final orders = authProvider.currentUser?.orders ?? [];
                    if (orders.isEmpty) {
                      return Container(
                        padding: const EdgeInsets.all(AppSizes.paddingLg),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                        ),
                        child: const Center(
                          child: Text(
                            'No orders yet',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.mediumGrey,
                            ),
                          ),
                        ),
                      );
                    }
                    return Column(
                      children: orders.map((order) {
                        return Column(
                          children: [
                            _buildOrderCard(
                              title: order['productName'] ?? 'Product',
                              price: order['price'] ?? 'N/A',
                              date: order['orderDate'] ?? 'N/A',
                              status: order['status'] ?? 'Processing',
                              imageUrl: order['imageUrl'] ?? '',
                            ),
                            const SizedBox(height: AppSizes.paddingMd),
                          ],
                        );
                      }).toList(),
                    );
                  },
                ),
                const SizedBox(height: AppSizes.paddingLg),
                if (_isEditing) ...[
                  Container(
                    width: double.infinity,
                    height: AppSizes.buttonHeight,
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _saveProfile,
                        child: const Center(
                          child: Text(
                            'Save Changes',
                            style: TextStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  Container(
                    width: double.infinity,
                    height: AppSizes.buttonHeight,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () async {
                          await context.read<AuthProvider>().logout();
                          // Clear cart on logout
                          if (mounted) {
                            context.read<CartProvider>().clearCart();
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              '/login',
                              (route) => false,
                            );
                          }
                        },
                        child: const Center(
                          child: Text(
                            AppStrings.logout,
                            style: TextStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrderCard({
    required String title,
    required String price,
    required String date,
    required String status,
    required String imageUrl,
  }) {
    // Determine status color and icon
    Color statusColor = AppColors.primary;
    IconData statusIcon = Icons.info;
    
    if (status == 'Delivered') {
      statusColor = Colors.green;
      statusIcon = Icons.check_circle;
    } else if (status == 'Shipped') {
      statusColor = Colors.blue;
      statusIcon = Icons.local_shipping;
    } else if (status == 'Processing') {
      statusColor = Colors.orange;
      statusIcon = Icons.hourglass_bottom;
    }
    
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingMd),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Order Image
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.network(
                  imageUrl,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 80,
                      height: 80,
                      color: AppColors.lightGrey,
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: AppColors.mediumGrey,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: AppSizes.paddingMd),
              // Order Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Ordered: $date',
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.mediumGrey,
                      ),
                    ),
                  ],
                ),
              ),
              // Action Icon
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.mediumGrey,
              ),
            ],
          ),
          const SizedBox(height: AppSizes.paddingMd),
          // Status Tracking
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.paddingMd,
              vertical: AppSizes.paddingSm,
            ),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: statusColor.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  statusIcon,
                  size: 16,
                  color: statusColor,
                ),
                const SizedBox(width: 8),
                Text(
                  'Status: $status',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const ProfileInfoRow({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.primary,
          ),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.mediumGrey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _EditableProfileRow extends StatelessWidget {
  final String label;
  final TextEditingController controller;

  const _EditableProfileRow({
    required this.label,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: 'Enter $label',
            hintStyle: const TextStyle(color: AppColors.mediumGrey),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(
                color: AppColors.accent,
                width: 2,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }
}
