abstract class PostDetailsEvent {}
class LoadPostDetailsEvent extends PostDetailsEvent {
  final int postId;
  
  LoadPostDetailsEvent(this.postId);
}