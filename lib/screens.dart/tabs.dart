import 'package:flutter/material.dart';
import 'package:mealsapp/models/data.dart';
import 'package:mealsapp/screens.dart/Categories.dart';
import 'package:mealsapp/screens.dart/meals.dart';
import 'package:mealsapp/models/meal.dart';
import 'package:mealsapp/screens.dart/filters.dart';
import 'package:mealsapp/widgets.dart/mealdrawer.dart';
import 'package:mealsapp/providers/meals_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mealsapp/providers/favorite-provider.dart';
import 'package:mealsapp/providers/filters-provider.dart';



class tabs extends ConsumerStatefulWidget{
    const tabs({super.key});

    @override
  ConsumerState<tabs> createState(){
    return _tabs();

  }

}

class _tabs extends ConsumerState<tabs>{
  int selectpageindex = 0;
  //final List<Meal> favoritemeal = [];
  //Map<Filter , bool> selectedfilters = kinitials;

  
    

  /*void togglefavoritemeal(Meal meal){
    final isExisting = favoritemeal.contains(meal);
    if(isExisting){
      setState(() {
        favoritemeal.remove(meal); 
      });
      favoritemessage('Removed from favorite');
                             //to add and remove instantly the favorites meal ui
    }else{
      setState(() {
        favoritemeal.add(meal);
        favoritemessage('Added to favorite');
      });
      
     
    }
    
  }*/

  void selectpage(index){
    setState(() {
      selectpageindex = index;
    });
  }   
           void onscreen(String identifier) async {
            Navigator.of(context).pop();                                  //to close the drawer 
            if(identifier == 'filters'){    
             await Navigator.of(context).push<Map<Filter,bool>>(       //from the filter screen it would carry the result filter or true or false
                MaterialPageRoute(builder: (ctx) => const  filters()));
                                              
            }                                          //when ontapped on the mealdrawer returns a string to communicate with the tabs screen 
  }
  @override
  Widget build(BuildContext context){
    final meals = ref.watch(mealsprovider);
   final activefilter = ref.watch(filtersprovider);
    final availablemeals = meals.where((meal) {
      if(activefilter[Filter.glutenset]! && !meal.isGlutenFree){
        return false;
      }
      if(activefilter[Filter.lactoseset]! && !meal.isLactoseFree){
        return false;
      }
      if(activefilter[Filter.veganset]! && !meal.isVegan){
        return false;
      }
      if(activefilter[Filter.vegetarianset]! && !meal.isVegetarian){
        return false;
      }
      return true;

    }).toList();   
                                                                //to list so that it is not in iterable 
    Widget activepage =  Categories(availablemeals: availablemeals,);
    Widget activetitlepage = Text('Categories');

    if(selectpageindex == 1){
      final favoritemeals = ref.watch(favoritemealsprovider);
      activepage = Meals( meals: favoritemeals,);
      activetitlepage = Text('Favourites');
    }
    return Scaffold(
      appBar: AppBar(
        title: activetitlepage
      ),
      drawer: mealdrawer(onScreen: onscreen,),                            //scaffold supports drawer 
      body : activepage,
      bottomNavigationBar: BottomNavigationBar(                //start with the bottomnavigator
        onTap: selectpage,
        currentIndex: selectpageindex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.set_meal,), label: 'categories'),
          BottomNavigationBarItem(icon:  Icon(Icons.star), label: 'Favorites')
        ],
        ),
    );
  }
}