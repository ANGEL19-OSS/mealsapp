import 'package:flutter/material.dart';
import 'package:mealsapp/models/category.dart';

class Category_item extends StatelessWidget{
  const Category_item({super.key,required this.category,required this.Onselectcategory});

  final Category category;
  final   Function() Onselectcategory;

  Widget build(BuildContext context){
      return Material(
        color: Colors.transparent,
  borderRadius: BorderRadius.circular(12),
        child: InkWell(                                  //expects a ontap and a child which required 
          onTap: (){
            Onselectcategory();
          },
          splashColor: Theme.of(context).primaryColor,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [
                  category.color.withOpacity(0.55),
                  category.color.withOpacity(0.9)
                ],
                begin: Alignment.topLeft,
                end :   Alignment.bottomRight)
                ),
          
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(category.title,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(           //the text on top of the container 
                    color: Theme.of(context).colorScheme.onBackground,
                  )
                   ),
                ),
              
          ),
          
        ),
      );
  }
}