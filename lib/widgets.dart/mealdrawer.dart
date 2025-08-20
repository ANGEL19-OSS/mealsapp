import 'package:flutter/material.dart';

class mealdrawer extends StatelessWidget{
  const mealdrawer({super.key,required this.onScreen});

  final void Function(String identifier) onScreen; 

  @override 
  Widget build(BuildContext context){
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.onPrimaryContainer,
                  Theme.of(context).colorScheme.primaryContainer.withOpacity(0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,)
            ),
            child: Row(
              children: [
                    Icon(Icons.fastfood,size: 48,color: Theme.of(context).colorScheme.primary ,),
                    SizedBox(width: 18,),
                    Text('Cooking Up!',style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color : Theme.of(context).colorScheme.primary
                    ),)
              ],
            )
          ), 
          ListTile(
            leading: Icon(Icons.restaurant,size: 24,color: Theme.of(context).colorScheme.onBackground,),
            title: Text('Meals',style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color : Theme.of(context).colorScheme.primary,),
          ),
          onTap: (){
            onScreen('meals');
          },
          ),
          ListTile(
            leading: Icon(Icons.restaurant,size: 24,color: Theme.of(context).colorScheme.onBackground,),
            title: Text('Filters',style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color : Theme.of(context).colorScheme.primary,),
          ),
          onTap: (){
            onScreen('filters');
          },
          )
              ],
            )
    
            );

            
        
  }
}