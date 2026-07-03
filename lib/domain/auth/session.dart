class AuthSession {
  final String accessToken;
  final String? username;
  final String? avatarUrl;

  const AuthSession({
    required this.accessToken,
    this.username,
    this.avatarUrl,
  });
}
