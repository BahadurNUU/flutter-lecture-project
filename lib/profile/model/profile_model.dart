class Profile {
  final String name;
  final String bio;
  final String avatarUrl;

  Profile({
    required this.name,
    required this.bio,
    required this.avatarUrl,
  });

  Profile copyWith({
    String? name,
    String? bio,
    String? avatarUrl,
  }) {
    return Profile(
      name: name ?? this.name,
      bio: bio ?? this.bio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
