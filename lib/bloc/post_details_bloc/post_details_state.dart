import 'package:vaave_assignment/model/comment_model.dart';
import 'package:vaave_assignment/model/post_model.dart';

class PostDetailsState {
  final PostModel? post;
  final List<CommentModel>? comments;
  final bool isLoading;
  final bool hasError;
  final String? errorMessage;

  PostDetailsState({
    this.post,
    this.comments,
    this.isLoading = false,
    this.hasError = false,
    this.errorMessage,
  });

  PostDetailsState copyWith({
    PostModel? post,
    List<CommentModel>? comments,
    bool? isLoading,
    bool? hasError,
    String? errorMessage,
  }) {
    return PostDetailsState(
      post: post ?? this.post,
      comments: comments ?? this.comments,
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
