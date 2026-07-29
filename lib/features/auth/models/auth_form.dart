class AuthForm {
  AuthForm({
    required this.email,
    required this.password,
    this.fullName = '',
    this.shopName = '',
  });

  final String email;
  final String password;
  final String fullName;
  final String shopName;
}
