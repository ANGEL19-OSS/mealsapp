

import 'package:flutter/material.dart';
import 'package:mealsapp/models/data.dart';
import 'package:mealsapp/models/meal.dart';
import 'package:mealsapp/screens.dart/mealdetails.dart';
import 'package:mealsapp/widgets.dart/mealitem.dart';

class Meals extends StatelessWidget{
  const Meals({super.key, this.title,required this.meals,});

  final String? title;
  final List<Meal> meals;  
  
  

  void Selectmeal(BuildContext context, Meal meal){
         Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => mealdetails(meal2: meal,)));           //in mealsscreen from mealitem
  }        //just to have the filtered meals at a time
   @override

  Widget build(BuildContext context){
    
    Widget content =  Center(child: Column(mainAxisSize: MainAxisSize.min, children : [Text('Uh...nothing here ',
           style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                ),
          ),
          const SizedBox(height: 16),
          Text(
            'Try selecting a different category!',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onBackground,
                ),
          ),
          
          ],
          ),
          );
           
        if(meals.isNotEmpty){
          content =  ListView.builder(
            itemCount: meals.length,
          itemBuilder: (ctx,index) =>
           mealitem(meal: meals[index],onSelectmeal: (meal){
            Selectmeal(context, meal);                                  //using a functions
           })               //filtered meals how many meals  would be there 
           );
         }
      
      if(title == null){
        return content;
      }
    return Scaffold(
      appBar: AppBar(
        title: Text(title!),
      ),
      body: content
    );
  }
  }
