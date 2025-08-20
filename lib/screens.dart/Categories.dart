
import 'package:flutter/material.dart';
import 'package:mealsapp/models/data.dart';
import 'package:mealsapp/screens.dart/meals.dart';
import 'package:mealsapp/widgets.dart/category_item.dart';
import 'package:mealsapp/models/category.dart';
import 'package:mealsapp/models/meal.dart';

class Categories extends StatefulWidget{
  const Categories({super.key,required this.availablemeals});


  final List<Meal> availablemeals;

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> with SingleTickerProviderStateMixin {       
  late AnimationController _animationController;       //defining it 

@override
  void initState(){                        //configuring it
    super.initState();
    _animationController = AnimationController(
      vsync: 
      this, 
      duration: const Duration(milliseconds: 300),
      upperBound: 1,
      lowerBound: 0,
      );
      _animationController.forward();     //to start the animation
  }

  @override
  void dispose(){
    _animationController.dispose();
    super.dispose();
  }

  void selectcategory(BuildContext context,Category category){
   final filteredmeals = widget.availablemeals .where((meal) => meal.categories.contains(category.id)).toList();     //only the meal that was selected will be sent
    Navigator.of(context).push(
      MaterialPageRoute(builder: (ctx)=>
      Meals(
        title: category.title,
        meals: filteredmeals,
     )
       )
    );
  }

Widget build(BuildContext context){
  return AnimatedBuilder(animation: _animationController,         //here wrapping the widget 
  child: GridView(
      padding:const  EdgeInsets.all(24),
      gridDelegate:const  SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3/2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        ),
        children: [
          //availablecategories.map((category)) => Category_item(category : category)                    instead of a map
           for( final category in availableCategories)
            Category_item(category: category,Onselectcategory: (){
              selectcategory(context,category);
             }
            ),
           
          
        ],
      ),
   builder: (context , child) =>SlideTransition(
    position: (
    Tween(
    begin: Offset(0, 0.3),
    end: Offset(0, 0)).animate(CurvedAnimation(  //animate canbe used instead of drive()
      parent: _animationController, curve: Curves.easeInOut))
   ),
   child: child,           //here the child is required 
   )
   
   );                                            //this says that 60 times a frame 

  
 
 
}
}