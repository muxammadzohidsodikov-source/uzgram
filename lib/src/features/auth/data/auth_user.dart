class AuthUser {
  const AuthUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.phone,
    required this.email,
    required this.birthDate,
    required this.isEmailVerified,
    required this.isPrivateAccount,
    this.gender,
    this.profilePhotoUrl,
    this.coverPhotoUrl,
    this.bio,
    this.website,
    this.isVerifiedBadge = false,
  });

  final String id;
  final String firstName;
  final String lastName;
  final String username;
  final String phone;
  final String email;
  final DateTime birthDate;
  final String? gender;
  final String? profilePhotoUrl;
  final String? coverPhotoUrl;
  final String? bio;
  final String? website;
  final bool isEmailVerified;
  final bool isPrivateAccount;
  final bool isVerifiedBadge;

  String get fullName => '$firstName $lastName';

  AuthUser copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? username,
    String? phone,
    String? email,
    DateTime? birthDate,
    String? gender,
    String? profilePhotoUrl,
    String? coverPhotoUrl,
    String? bio,
    String? website,
    bool? isEmailVerified,
    bool? isPrivateAccount,
    bool? isVerifiedBadge,
  }) {
    return AuthUser(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      username: username ?? this.username,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      birthDate: birthDate ?? this.birthDate,
      gender: gender ?? this.gender,
      profilePhotoUrl: profilePhotoUrl ?? this.profilePhotoUrl,
      coverPhotoUrl: coverPhotoUrl ?? this.coverPhotoUrl,
      bio: bio ?? this.bio,
      website: website ?? this.website,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isPrivateAccount: isPrivateAccount ?? this.isPrivateAccount,
      isVerifiedBadge: isVerifiedBadge ?? this.isVerifiedBadge,
    );
  }
}

