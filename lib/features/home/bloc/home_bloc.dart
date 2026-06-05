import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:blocexercise2/features/home/bloc/home_event.dart';
import 'package:blocexercise2/features/home/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState>{
  HomeBloc():super(HomeInitialState()){
    on<HomeIncEvent>(homeIncEvent);
    on<HomeSnackBarEvent>(homeSnackBarEvent);
  }
  int val=0;

  FutureOr<void> homeIncEvent(HomeIncEvent event, Emitter<HomeState> emit) {
    val++;
    emit(HomeIncState(val));
  }

  FutureOr<void> homeSnackBarEvent(HomeSnackBarEvent event, Emitter<HomeState> emit) {
    emit(HomeSnackBarState());
  }
}