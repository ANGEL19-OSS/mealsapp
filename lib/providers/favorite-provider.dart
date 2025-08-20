import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mealsapp/models/meal.dart';


class FavoritemealsNotifier extends StateNotifier<List<Meal>>{
  FavoritemealsNotifier() : super([]);

bool togglefavoritestatus(Meal meal){
   final isfavorite = state.contains(meal);               //state is the one saying it is carrying a list
   if(isfavorite){
   state = state.where((m) => m.id != meal.id).toList();
   return false;
   }else{
       state = [...state,meal];  
       return true;                  //add it to the list
   }  

}
}
final favoritemealsprovider = StateNotifierProvider<FavoritemealsNotifier , List<Meal>>((ref) {
  return FavoritemealsNotifier();
},);     
