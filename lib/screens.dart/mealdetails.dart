import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mealsapp/models/meal.dart';
import 'package:mealsapp/screens.dart/meals.dart';
import 'package:mealsapp/providers/favorite-provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class mealdetails extends ConsumerWidget{
  const mealdetails({super.key,required this.meal2});


final Meal meal2;          //directly from the provider



   Widget build(BuildContext context ,  WidgetRef ref){
   final found = ref.watch(favoritemealsprovider).contains(meal2); 
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
           title: Text(meal2.title,style: TextStyle(color: Colors.white),),
           actions: [
            IconButton(
              onPressed: (){
                 final added = ref.read(favoritemealsprovider.notifier).             //we have notifier
                  togglefavoritestatus(meal2);  
                   ScaffoldMessenger.of(context).clearSnackBars();
                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                   content: Text(added ? 'Meal added to favorite' : 'Meal removed from favorite') )
      );                                               
              },
              icon: AnimatedSwitcher(
              duration : const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return RotationTransition(turns: animation , child: child);        //turns expects a animation //rotation expects a child
              },
              child: Icon(found ? Icons.star : Icons.star_border,
              key: ValueKey(found))     //telling icon the future animation using key
              )
              )
           ],
        ),
        body:
           SingleChildScrollView(
             child: Column(
              children: [
                       Hero(
                        tag: meal2.id,
                         child: Image.network(meal2.imageUrl,
                         height: 200,
                         width: double.infinity,
                         fit: BoxFit.cover,
                         ),
                       ),
                       SizedBox(height: 14,),
                       Text('Ingredients',
                       style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold
                       )),
                       SizedBox(height: 14,),
                       for (final details in meal2.ingredients)
                       Text(details,
                       style:  Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold
                       ) ,),
                        const SizedBox(height: 24),
                         Text(
                            'Steps',
                             style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                       SizedBox(height: 14 ,),
                       for(final details2 in meal2.steps)
                       Padding(
                         padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 12,
                         ),
                         child: Text(details2,
                         textAlign: TextAlign.center,
                         style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Theme.of(context).colorScheme.onBackground
                         ),
                          ),
                       ),
              ],
                     ),
           ),
        ),
    );
  
   }
}