import 'package:flutter/widgets.dart';
import 'package:untitled1/stethoscope.dart';

import 'dbsqfliteexample.dart';
void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  Stethoscope stethoscope1=Stethoscope(brand: "brand 1", price: 1000);
  await DbSqfliteExample.addStethoscope(stethoscope1);
  Stethoscope stethoscope2=Stethoscope(brand: "brand 2", price: 4000);
  await DbSqfliteExample.addStethoscope(stethoscope2);
  print(await DbSqfliteExample.getAllStethoscope());

}