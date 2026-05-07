class LoginResponse {
  final String message;
  final User user;
  final String token;
  final List<dynamic> businesses;

  LoginResponse({
    required this.message,
    required this.user,
    required this.token,
    required this.businesses,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      message: json['message'] ?? '',
      user: User.fromJson(json['user']),
      token: json['token'] ?? '',
      businesses: json['businesses'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'user': user.toJson(),
      'token': token,
      'businesses': businesses,
    };
  }
}

class User {
  final String? userPhoto;
  final String? userPassword;
  final dynamic usersBusinesses;

  final String id;
  final String userName;
  final String normalizedUserName;

  final String email;
  final String normalizedEmail;

  final bool emailConfirmed;

  final String passwordHash;
  final String securityStamp;
  final String concurrencyStamp;

  final String? phoneNumber;
  final bool phoneNumberConfirmed;

  final bool twoFactorEnabled;

  final dynamic lockoutEnd;
  final bool lockoutEnabled;

  final int accessFailedCount;

  User({
    required this.userPhoto,
    required this.userPassword,
    required this.usersBusinesses,
    required this.id,
    required this.userName,
    required this.normalizedUserName,
    required this.email,
    required this.normalizedEmail,
    required this.emailConfirmed,
    required this.passwordHash,
    required this.securityStamp,
    required this.concurrencyStamp,
    required this.phoneNumber,
    required this.phoneNumberConfirmed,
    required this.twoFactorEnabled,
    required this.lockoutEnd,
    required this.lockoutEnabled,
    required this.accessFailedCount,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userPhoto: json['userPhoto'],
      userPassword: json['userPassword'],
      usersBusinesses: json['usersBusinesses'],

      id: json['id'] ?? '',
      userName: json['userName'] ?? '',
      normalizedUserName: json['normalizedUserName'] ?? '',

      email: json['email'] ?? '',
      normalizedEmail: json['normalizedEmail'] ?? '',

      emailConfirmed: json['emailConfirmed'] ?? false,

      passwordHash: json['passwordHash'] ?? '',
      securityStamp: json['securityStamp'] ?? '',
      concurrencyStamp: json['concurrencyStamp'] ?? '',

      phoneNumber: json['phoneNumber'],
      phoneNumberConfirmed: json['phoneNumberConfirmed'] ?? false,

      twoFactorEnabled: json['twoFactorEnabled'] ?? false,

      lockoutEnd: json['lockoutEnd'],
      lockoutEnabled: json['lockoutEnabled'] ?? false,

      accessFailedCount: json['accessFailedCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userPhoto': userPhoto,
      'userPassword': userPassword,
      'usersBusinesses': usersBusinesses,
      'id': id,
      'userName': userName,
      'normalizedUserName': normalizedUserName,
      'email': email,
      'normalizedEmail': normalizedEmail,
      'emailConfirmed': emailConfirmed,
      'passwordHash': passwordHash,
      'securityStamp': securityStamp,
      'concurrencyStamp': concurrencyStamp,
      'phoneNumber': phoneNumber,
      'phoneNumberConfirmed': phoneNumberConfirmed,
      'twoFactorEnabled': twoFactorEnabled,
      'lockoutEnd': lockoutEnd,
      'lockoutEnabled': lockoutEnabled,
      'accessFailedCount': accessFailedCount,
    };
  }
}