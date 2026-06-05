
abstract class HomeState {}
class HomeInitialState extends HomeState{}
abstract class HomeActionState extends HomeState{}
class HomeSnackBarState extends HomeActionState{}
class HomeIncState extends HomeState{
  final int value;
  HomeIncState(this.value);
}