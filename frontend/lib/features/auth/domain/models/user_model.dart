/// User model representing a user in the application
class UserModel {
  final String? id;
  final String? email;
  final String? name;
  final int? age;
  final String? timezone;
  final bool isAuthenticated;
  final bool isVerified;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  /// Creates a new user model
  const UserModel({
    this.id,
    this.email,
    this.name,
    this.age,
    this.timezone,
    this.isAuthenticated = false,
    this.isVerified = false,
    this.createdAt,
    this.updatedAt,
  });

  /// Creates a copy of this user model with the given fields replaced with the new values
  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    int? age,
    String? timezone,
    bool? isAuthenticated,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      age: age ?? this.age,
      timezone: timezone ?? this.timezone,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Converts this user model to a map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'age': age,
      'timezone': timezone,
      'isAuthenticated': isAuthenticated,
      'isVerified': isVerified,
      'createdAt': createdAt?.millisecondsSinceEpoch,
      'updatedAt': updatedAt?.millisecondsSinceEpoch,
    };
  }

  /// Creates a user model from a map
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      email: map['email'],
      name: map['name'],
      age: map['age'],
      timezone: map['timezone'],
      isAuthenticated: map['isAuthenticated'] ?? false,
      isVerified: map['isVerified'] ?? false,
      createdAt: map['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['createdAt'])
          : null,
      updatedAt: map['updatedAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['updatedAt'])
          : null,
    );
  }

  /// Creates an empty user model
  factory UserModel.empty() {
    return const UserModel(
      isAuthenticated: false,
      isVerified: false,
    );
  }

  /// Creates a user model for a guest user
  factory UserModel.guest() {
    return UserModel(
      id: 'guest',
      name: 'Guest',
      isAuthenticated: true,
      isVerified: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}
