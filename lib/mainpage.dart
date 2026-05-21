import 'package:flutter/material.dart';
import 'package:untitled1/dbsqfliteexample.dart';
import 'package:untitled1/stethoscope.dart';
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  List<Stethoscope> allStethoscope=[];
  TextEditingController brandController=TextEditingController();
  TextEditingController priceController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Example"),
      actions: [IconButton(onPressed: () async{
        allStethoscope=await DbSqfliteExample.getAllStethoscope();
        setState(() {

        });
      }, icon: Icon(Icons.add))],),
      body:Column(
        children: [
          TextField(controller: brandController,),
          TextField(controller: priceController,),
          ElevatedButton(onPressed: () async{
            await DbSqfliteExample.addStethoscope(
              Stethoscope(brand: brandController.text,
                  price: int.parse(priceController.text))
            );
            allStethoscope=await DbSqfliteExample.getAllStethoscope();
            setState(() {

            });
          },
              child: Text("add")),
          Expanded(child:
          ListView.builder(
              itemCount: allStethoscope.length,
              itemBuilder: (context,index){
                Stethoscope currentStethoscope =allStethoscope[index];
                return Card(
                  child: ListTile(
                    leading: Text("id ${currentStethoscope.id}"),
                    title: Text("brand ${currentStethoscope.brand}"),
                    subtitle: Text("price ${currentStethoscope.price}"),
                  ),
                );
              })
          )
        ],
      )
    );
  }
}
