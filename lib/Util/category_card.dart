import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {

  final iconImagePath;
  final String categoryName;
  final Function()? onTap;

CategoryCard({
     this.onTap,
    required this.iconImagePath,
 required this.categoryName,

});



  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 25.0),
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12),
            color: Colors.lightBlueAccent[100],
          ),
          child: Row(
            children: [
              Image.asset(iconImagePath,height: 30,),
              SizedBox(width: 10,),
              Text(categoryName),
            ],
          ),
        ),
      ),
    );
  }
}
