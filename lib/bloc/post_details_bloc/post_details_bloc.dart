import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vaave_assignment/bloc/post_details_bloc/post_details_event.dart';
import 'package:vaave_assignment/bloc/post_details_bloc/post_details_state.dart';
import 'package:vaave_assignment/services/api_client.dart';

class PostDetailsBloc extends Bloc<PostDetailsEvent, PostDetailsState> {
  final ApiClient apiClient;

  PostDetailsBloc(this.apiClient) : super(PostDetailsState()) {
    on<LoadPostDetailsEvent>(_onLoadPostDetails);
  }

  Future<void> _onLoadPostDetails(
    LoadPostDetailsEvent event,
    Emitter<PostDetailsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, hasError: false));
    
    try {
      final comments = await apiClient.fetchCommentsForPost(event.postId);
      
      emit(state.copyWith(
        comments: comments,
        isLoading: false,
        hasError: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      ));
    }
  }
}
