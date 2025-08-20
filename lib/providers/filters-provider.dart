import 'package:flutter_riverpod/flutter_riverpod.dart';

enum Filter  {
   glutenset,
  lactoseset,
  veganset,
  vegetarianset,
}

class FiltersNotifier extends StateNotifier<Map<Filter , bool>>{
  FiltersNotifier() :super({
    Filter.glutenset : false,
    Filter.lactoseset : false,      
    Filter.veganset : false,                                  //initially all the filters are set to false 
    Filter.vegetarianset:false,
  });


 void setfilter(Map<Filter , bool> chosenfilters){
       state = chosenfilters;                                  //replacing the whole list 
 }
  void setFilter(Filter filter , bool isactive){
    state = {                                                // a new map 
      ...state,                                             //with old key-pair valuee
      filter :isactive,
    };
  }
}

final filtersprovider = StateNotifierProvider<FiltersNotifier , Map<Filter ,bool>>((ref) =>     //A Filternotifier which as a result of a map
FiltersNotifier() );