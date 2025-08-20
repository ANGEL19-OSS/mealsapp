import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mealsapp/models/meal.dart';
import 'package:mealsapp/screens.dart/mealdetails.dart';
import 'package:mealsapp/screens.dart/meals.dart';
import 'package:mealsapp/widgets.dart/mealstrait.dart';
import 'package:transparent_image/transparent_image.dart';

class mealitem extends StatelessWidget{
  const mealitem({super.key,required this.meal,required this.onSelectmeal});

  final Meal meal;
  final void Function(Meal meal) onSelectmeal;                     //here the type Meal meal     

  String get Complexitytext{
    return meal.complexity.name[0].toUpperCase() + meal.complexity.name.substring(1);
  }

  
  String get affordabilitytext{
    return meal.affordability.name[0].toUpperCase() + meal.affordability.name.substring(1);
  }

  Widget build(BuildContext context){
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,  
      clipBehavior: Clip.hardEdge,     //for a 3d effect 
      child: InkWell(
        onTap: (){
         onSelectmeal(meal);                                       //here passing filtered meal
        },
        child: Stack(
            children: [
              Hero(
                tag: meal.id,
                child: FadeInImage(
                  placeholder: MemoryImage(kTransparentImage),
                   image: NetworkImage(meal.imageUrl),
                   fit: BoxFit.cover,
                   height: 200,
                   width: double.infinity,        //double.infinity taking as much width as possible
                   ),
              ),
              Positioned(
                bottom: 0,
                left : 0,
                right : 0,
                child: Container(
                  color: Colors.black54,
                  padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 44 ),
                  child: Column(
                    
                    children: [
                      Text(
                      meal.title,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      style: const  TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                      ))  //very long text..
                      ,
                      const SizedBox(height: 12,),
                       Row(
                        mainAxisAlignment: MainAxisAlignment.center,                                               //if complexity as in first letter to be capital letter
                        children: [
                            mealstrait(icon : Icons.schedule , label: '${meal.duration} min'),
                            mealstrait(icon: Icons.work, label: '$Complexitytext'),
                            mealstrait(icon: Icons.attach_money, label: '$affordabilitytext')  //this is placed in  row side in left right 
                        ],                                                                        //because of the positioned 
                      )
                    ],
                  ),
                ))
            ],
          
        )
        ,
      )
    );
  }
}