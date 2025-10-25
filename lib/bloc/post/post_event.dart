abstract class PostEvent {}

class GetPostsListEvent extends PostEvent {}

class SearchPostsEvent extends PostEvent {
  final String query;

  SearchPostsEvent(this.query);
}
