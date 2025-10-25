abstract class UserDetailsEvent {}

class LoadUserDetailsEvent extends UserDetailsEvent {
  final int userId;

  LoadUserDetailsEvent(this.userId);
}
