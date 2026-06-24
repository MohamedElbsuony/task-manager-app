class TokenResponse {
  final String accessToken;
  final String refreshToken;

  TokenResponse({required this.accessToken, required this.refreshToken});

  /// Factory method to parse from JSON
  factory TokenResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    if (data == null) {
      throw Exception("Missing 'data' field in token response");
    }

    final accessToken = data['access_token'] as String?;
    final refreshToken = data['refresh_token'] as String?;

    if (accessToken == null || refreshToken == null) {
      throw Exception("Missing tokens in token response");
    }

    return TokenResponse(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }
}