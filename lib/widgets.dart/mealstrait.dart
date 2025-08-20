import 'package:flutter/material.dart';
import 'package:mealsapp/models/meal.dart';

class mealstrait extends StatelessWidget{
  const mealstrait({super.key,required this.icon ,required this.label});

  final IconData icon;
  final String label;

  Widget build(BuildContext context){
    return Row(
      children: [
        Icon(icon , size: 17, color: Colors.white,),
        SizedBox(width: 6,),
        Text(label, style: TextStyle(color: Colors.white),)
      ],
    );
  }
}