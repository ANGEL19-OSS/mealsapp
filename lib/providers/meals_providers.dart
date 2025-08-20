import  'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mealsapp/models/data.dart';

final  mealsprovider = Provider((ref) {
  return dummyMeals;
});
