class AppUser {
  final String id;
  final String firstName;
  final String lastName;
  final String username;
  final String email;
  final String token;

  const AppUser({
    required this.id,
    required this.email,
    required this.token,
    required this.firstName,
    required this.lastName,
    required this.username,
  });
}

//User model ends Here
