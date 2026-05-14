class AppUser {

  String fullName;

  final String regNumber;

  String password;

  final String role;

  String email;

  String phoneNumber;

  String profileImage;

  AppUser({

    required this.fullName,

    required this.regNumber,

    required this.password,

    required this.role,

    this.email = '',

    this.phoneNumber = '',

    this.profileImage =
        'assets/profile.jpg',
  });
}