import 'package:vaave_assignment/model/post_model.dart';

class PostState {
  final List<PostModel>? postList;
  final List<PostModel>? allPostList;
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;
  final String searchQuery;

  PostState({
    this.postList,
    this.allPostList,
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
    this.searchQuery = '',
  });

  PostState copyWith({
    List<PostModel>? postList,
    List<PostModel>? allPostList,
    bool? isLoading,
    bool? hasError,
    String? errorMessage,
    String? searchQuery,
  }) {
    return PostState(
      postList: postList ?? this.postList,
      allPostList: allPostList ?? this.allPostList,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}
