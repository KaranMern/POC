class AuthState {
  final bool isLoading;
  final String? userName;
  final String? userEmail;
  final String? photoUrl;
  final String? errorMessage;

  const AuthState({
    this.isLoading = false,
    this.userName,
    this.userEmail,
    this.photoUrl,
    this.errorMessage,
  });

  bool get isLoggedIn => userEmail != null;

  AuthState copyWith({
    bool? isLoading,
    String? userName,
    String? userEmail,
    String? photoUrl,
    String? errorMessage,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      photoUrl: photoUrl ?? this.photoUrl,
      errorMessage: errorMessage,
    );
  }
}


