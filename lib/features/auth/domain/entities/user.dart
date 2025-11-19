/// User Entity
/// 
/// Represents an application user
/// Core domain entity

class User {
  final String id;
  final String email;
  final String displayName;
  final UserPreferences? preferences;

  User({
    required this.id,
    required this.email,
    required this.displayName,
    this.preferences,
  }) : assert(email.isNotEmpty, 'Email cannot be empty'),
       assert(displayName.isNotEmpty, 'Display name cannot be empty');

  bool hasCompletedSession(String sessionId) {
    // TODO: Implement session completion check
    return false;
  }

  User copyWith({
    String? id,
    String? email,
    String? displayName,
    UserPreferences? preferences,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      preferences: preferences ?? this.preferences,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'User($displayName, $email)';
}

class UserPreferences {
  final String? preferredLanguage;
  final bool? emailNotifications;
  final String? defaultCurrency;

  const UserPreferences({
    this.preferredLanguage,
    this.emailNotifications,
    this.defaultCurrency,
  });

  UserPreferences copyWith({
    String? preferredLanguage,
    bool? emailNotifications,
    String? defaultCurrency,
  }) {
    return UserPreferences(
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      defaultCurrency: defaultCurrency ?? this.defaultCurrency,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserPreferences &&
          runtimeType == other.runtimeType &&
          preferredLanguage == other.preferredLanguage &&
          emailNotifications == other.emailNotifications &&
          defaultCurrency == other.defaultCurrency;

  @override
  int get hashCode =>
      preferredLanguage.hashCode ^
      emailNotifications.hashCode ^
      defaultCurrency.hashCode;
}

