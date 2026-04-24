class User {
  final String uid;
  final String email;
  final String fullName;
  final String nickname;
  final String? phoneNumber;
  final String? address;
  final String? gender;
  final String? birthYear;
  final String? country;
  final String? profileImage;
  final List<Map<String, dynamic>> orders;

  User({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.nickname,
    this.phoneNumber,
    this.address,
    this.gender,
    this.birthYear,
    this.country,
    this.profileImage,
    this.orders = const [],
  });
}
