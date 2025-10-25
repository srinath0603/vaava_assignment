import 'package:vaave_assignment/model/user_model.dart';

class UserDetailsState {
  final UserModel? user;
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;

  UserDetailsState({
    this.user,
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
  });

  UserDetailsState copyWith({
    UserModel? user,
    bool? isLoading,
    bool? hasError,
    String? errorMessage,
  }) {
    return UserDetailsState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
