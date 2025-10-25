import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vaave_assignment/bloc/user_bloc/user_event.dart';
import 'package:vaave_assignment/bloc/user_bloc/user_state.dart';

import 'package:vaave_assignment/services/api_client.dart';

class UserDetailsBloc extends Bloc<UserDetailsEvent, UserDetailsState> {
  final ApiClient apiClient;

  UserDetailsBloc(this.apiClient) : super(UserDetailsState()) {
    on<LoadUserDetailsEvent>(_onLoadUserDetails);
  }

  Future<void> _onLoadUserDetails(
    LoadUserDetailsEvent event,
    Emitter<UserDetailsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, hasError: false));

    try {
      final user = await apiClient.fetchUser(event.userId);
      log("Fetched user: ${user.name}");

      emit(state.copyWith(
        user: user,
        isLoading: false,
        hasError: false,
      ));
    } catch (e) {
      log("Error fetching user: $e");
      emit(state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      ));
    }
  }
}
