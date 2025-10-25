import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vaave_assignment/bloc/post/post_event.dart';
import 'package:vaave_assignment/bloc/post/post_state.dart';
import 'package:vaave_assignment/services/api_client.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final ApiClient apiClient;

  PostBloc({required this.apiClient}) : super(PostState()) {
    on<GetPostsListEvent>(_onGetPostsList);
    on<SearchPostsEvent>(_onSearchPosts);
  }

  Future<void> _onGetPostsList(
    GetPostsListEvent event,
    Emitter<PostState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, hasError: false));
    try {
      final response = await apiClient.fetchPosts();
      log("Fetched ${response.length} posts");
      emit(state.copyWith(
        postList: response,
        allPostList: response,
        isLoading: false,
        hasError: false,
      ));
    } catch (e) {
      log("Error fetching posts: $e");
      emit(state.copyWith(
        isLoading: false,
        hasError: true,
        errorMessage: e.toString(),
      ));
    }
  }

  void _onSearchPosts(
    SearchPostsEvent event,
    Emitter<PostState> emit,
  ) {
    final query = event.query.toLowerCase();

    if (query.isEmpty) {
      emit(state.copyWith(
        postList: state.allPostList,
        searchQuery: '',
      ));
    } else {
      final filteredPosts = state.allPostList?.where((post) {
        return post.title.toLowerCase().contains(query) ||
            post.username.toLowerCase().contains(query);
      }).toList();

      emit(state.copyWith(
        postList: filteredPosts,
        searchQuery: query,
      ));
    }
  }
}
