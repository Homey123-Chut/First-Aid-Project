import 'package:flutter/material.dart';
import 'package:first_aid/ui/widgets/header.dart';
import 'package:first_aid/ui/widgets/buttom.dart';
import 'package:first_aid/ui/widgets/category_card.dart';
import 'package:first_aid/models/firstAidCategory.dart';
import 'package:first_aid/ui/screens/symptom_screen.dart';

class CategoryScreen extends StatefulWidget {
  final String categoryTitle;
  final List<FirstAidCategory> categories;

  const CategoryScreen({
    super.key,
    required this.categoryTitle,
    required this.categories,
  });

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
   void _navigateToSymptomDetail(FirstAidCategory category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SymptomDetailScreen(
          category: category,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      body: Column(
        children: [
          Header(),
          
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Text(
              widget.categoryTitle,
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: widget.categories.length,
              itemBuilder: (context, index) {
                final category = widget.categories[index];
                return CategoryListItem(
                  imagePath: category.imagePath,
                  title: category.title,
                  onTap: () {_navigateToSymptomDetail(category);
                  },
                );
              },
            ),
          ),

          CustomBottomNavBar(),
        ],
      ),
    );
  }

 
}
