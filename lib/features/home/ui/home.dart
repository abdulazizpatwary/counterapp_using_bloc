import 'package:blocexercise2/features/home/bloc/home_bloc.dart';
import 'package:blocexercise2/features/home/bloc/home_event.dart';
import 'package:blocexercise2/features/home/bloc/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  HomeBloc homeBloc = HomeBloc();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    homeBloc.add(HomeIncEvent());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter App'),),
      body: BlocConsumer<HomeBloc,HomeState>(
        bloc: homeBloc,
        listenWhen:(previous,current)=>current is HomeActionState ,
          buildWhen: (previous,current)=>current is !HomeActionState,
          builder: (context,state){
          switch(state.runtimeType){
            case const(HomeIncState):
              final succssState = state as HomeIncState;
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(succssState.value.toString(),style: TextStyle(fontWeight: FontWeight.w500,fontSize: 18),),
                    SizedBox(height: 10,),
                    ElevatedButton(onPressed: (){
                      homeBloc.add(HomeSnackBarEvent());
                    }, child: Text('Show SnacKbar')),
                  ],
                ),
              );
              default:
                return Text('SomeThingWentWrong');

          }

          }, listener: (context,state){
          if(state is HomeSnackBarState){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added')));
          }
      }),
      /*body: BlocListener<HomeBloc,HomeState>(
        bloc: homeBloc,
        //listenWhen: state is HomeActionState,
          listener: (context,state){
          if(state is HomeSnackBarState){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added')));
          }

          },
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(1.toString(),style: TextStyle(fontWeight: FontWeight.w500,fontSize: 18),),
                SizedBox(height: 10,),
                ElevatedButton(onPressed: (){
                  homeBloc.add(HomeSnackBarEvent());
                }, child: Text('Show SnacKbar')),
              ],
            ),
          ),
      ),*/
      /*body: BlocBuilder<HomeBloc,HomeState>(
        bloc: homeBloc,
        builder: (context,state) {
          switch (state.runtimeType) {
            case const (HomeIncState):
              final successState =state as HomeIncState;
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(successState.value.toString(),style: TextStyle(fontWeight: FontWeight.w500,fontSize: 18),),
                  ],
                ),
              );
              default:
                return Center(child: Text('SomeThing Went Wrong'));
          }

        }
      ),*/
      floatingActionButton: FloatingActionButton(onPressed: (){
        homeBloc.add(HomeIncEvent());
      },child: Icon(Icons.add),),
    );
  }
}
