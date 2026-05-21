import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled1/cubitexample.dart';
import 'package:untitled1/stateexample.dart';
import 'package:untitled1/stethoscope.dart';
class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Stethoscope"),
      backgroundColor: Colors.blue,),
      body: BlocBuilder<CubitExample,Stateexample>(
          builder: (context,state){
        if(state is LoadingState)
          {
            return const LinearProgressIndicator();
          }
        else if(state is LoadedState)
          {
            List<Stethoscope> allStethoscopes=state.listStethoscope;
            return ListView.builder(
                itemCount: allStethoscopes.length,
                itemBuilder: (context,index)
            {
              Stethoscope currentStethoscope=allStethoscopes[index];
              return Card(
                child: ListTile(
                  leading: Text("id ${currentStethoscope.id}"),
                  title: Text("brand ${currentStethoscope.brand}"),
                  subtitle: Text("price ${currentStethoscope.price}"),
                ),
              );
            });
          }
        else if(state is ErrorState)
          {
            return Text("Error ${state.erMessage}");
          }
        return Text("Undefined Stated");
      }),
    );
  }
}
