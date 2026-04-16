class UserModel {
  final int id;
  final String name;
  final String email;
  final String? phone;
  final String role;
  final int? subscriptionPlanId;
  final String? subscriptionExpiresAt;
  final String? currentLevel;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    required this.role,
    this.subscriptionPlanId,
    this.subscriptionExpiresAt,
    this.currentLevel,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      role: json['role'],
      subscriptionPlanId: json['subscription_plan_id'],
      subscriptionExpiresAt: json['subscription_expires_at'],
      currentLevel: json['current_level'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'subscription_plan_id': subscriptionPlanId,
      'subscription_expires_at': subscriptionExpiresAt,
      'current_level': currentLevel,
    };
  }
}
