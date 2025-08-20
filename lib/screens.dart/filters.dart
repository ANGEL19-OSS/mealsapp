import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mealsapp/providers/filters-provider.dart';

class filters extends ConsumerWidget{
  const filters({super.key});
  @override
  Widget build(BuildContext context,WidgetRef ref){             
    final activefilters = ref.watch(filtersprovider);          //WidgetRef for a stateless widget    //                                
    return Scaffold(
      appBar: AppBar(
        title: Text('Your Filters'),
      ),

    body: 
     Column(
        children: [
          SwitchListTile(
            value:
             activefilters[Filter.glutenset]!,
              onChanged:(isChecked){
                ref.watch(filtersprovider.notifier).setFilter(Filter.glutenset, isChecked);
              } ,
              title: 
            Text('Gluten-free',style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: Theme.of(context).colorScheme.onBackground
            ),),
            subtitle: Text('Only include gluten-free meals',
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
              color: Theme.of(context).colorScheme.onBackground)),
            
            activeColor: Theme.of(context).colorScheme.tertiary,             //changes when it is off
            contentPadding: EdgeInsets.only(left: 34, right: 22 ),               //provide space inbetween the contents in tiles
            ),
      
            SwitchListTile(
            value:
             activefilters[Filter.lactoseset]!,
              onChanged:(isChecked){
                ref.watch(filtersprovider.notifier).setFilter(Filter.lactoseset, isChecked);
              } ,
              title: 
            Text('Lactose-free',style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: Theme.of(context).colorScheme.onBackground
            ),),
            subtitle: Text('Only include lactose-free meals',
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
              color: Theme.of(context).colorScheme.onBackground)),
            
            activeColor: Theme.of(context).colorScheme.tertiary,             //changes when it is off
            contentPadding: EdgeInsets.only(left: 34, right: 22 ),               //provide space inbetween the contents in tiles
            ),
      
            SwitchListTile(
            value:
            activefilters[Filter.vegetarianset]!,
              onChanged:(isChecked){
                ref.watch(filtersprovider.notifier).setFilter(Filter.vegetarianset, isChecked);
              } ,
              title: 
            Text('Vegetarian',style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: Theme.of(context).colorScheme.onBackground
            ),),
            subtitle: Text('Only include Vegetarian meals',
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
              color: Theme.of(context).colorScheme.onBackground)),
            
            activeColor: Theme.of(context).colorScheme.tertiary,             //changes when it is off
            contentPadding: EdgeInsets.only(left: 34, right: 22 ),               //provide space inbetween the contents in tiles
            ),
      
            SwitchListTile(
            value:
             activefilters[Filter.veganset]!,
              onChanged:(isChecked){
                ref.watch(filtersprovider.notifier).setFilter(Filter.veganset, isChecked);
              } ,
              title: 
            Text('Vegan',style: Theme.of(context).textTheme.titleMedium!.copyWith(
              color: Theme.of(context).colorScheme.onBackground
            ),),
            subtitle: Text('Only include Vegan meals',
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
              color: Theme.of(context).colorScheme.onBackground)),
            
            activeColor: Theme.of(context).colorScheme.tertiary,             //changes when it is off
            contentPadding: EdgeInsets.only(left: 34, right: 22 ),               //provide space inbetween the contents in tiles
            ),
        ],
      ),
    );
  }
}