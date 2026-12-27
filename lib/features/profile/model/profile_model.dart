class ProfileModel {
  const ProfileModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.plan,
    required this.requestsUsed,
    required this.requestsLimit,
  });

  final String firstName;
  final String lastName;
  final String email;
  final String plan;
  final int requestsUsed;
  final int requestsLimit;

  String get fullName {
    final combined = '$firstName $lastName'.trim();
    return combined.isNotEmpty ? combined : 'Unknown';
  }

  double get usageRatio =>
      requestsLimit > 0 ? (requestsUsed / requestsLimit).clamp(0.0, 1.0) : 0.0;

  factory ProfileModel.fromApiJson(Map<String, dynamic> json) {
    final responseJson = (json['response'] as Map<String, dynamic>?) ?? const {};
    final accountJson =
        (responseJson['account'] as Map<String, dynamic>?) ?? const {};
    final subscriptionJson =
        (responseJson['subscription'] as Map<String, dynamic>?) ?? const {};
    final requestsJson =
        (responseJson['requests'] as Map<String, dynamic>?) ?? const {};

    return ProfileModel(
      firstName: (accountJson['firstname'] as String?) ?? '',
      lastName: (accountJson['lastname'] as String?) ?? '',
      email: (accountJson['email'] as String?) ?? '-',
      plan: (subscriptionJson['plan'] as String?) ?? 'Free',
      requestsUsed: (requestsJson['current'] as num?)?.toInt() ?? 0,
      requestsLimit: (requestsJson['limit_day'] as num?)?.toInt() ?? 100,
    );
  }
}
