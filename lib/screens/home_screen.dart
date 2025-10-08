import 'package:flutter/material.dart';
import '../models/recipe.dart';
import 'details_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // recipe list
  final List<Recipe> recipes = [
    Recipe(
      title: 'Spaghetti Carbonara',
      ingredients: [
        '200g spaghetti',
        '100g pancetta',
        '2 large eggs',
        '50g pecorino cheese',
        'Black pepper'
      ],
      instructions:
          '1. Cook spaghetti. \n2. Fry pancetta until crisp. \n3. Whisk eggs and cheese. \n4. Combine spaghetti with pancetta. \n5. Pour egg mixture over pasta, stirring quickly. \n6. Season with pepper.',
    ),
    Recipe(
      title: 'Classic Pancakes',
      ingredients: [
        '1.5 cups all-purpose flour',
        '2 tbsp sugar',
        '2 tsp baking powder',
        '1 tsp salt',
        '1.25 cups milk',
        '1 large egg',
        '2 tbsp melted butter'
      ],
      instructions:
          '1. Mix dry ingredients in a bowl. \n2. In another bowl, mix milk, egg, and melted butter. \n3. Pour wet ingredients into dry and stir until just combined. \n4. Cook on a preheated griddle until golden brown on both sides.',
    ),
    Recipe(
      title: 'Simple Guacamole',
      ingredients: [
        '3 ripe avocados',
        '1 lime, juiced',
        '1/2 cup diced onion',
        '1/2 cup cilantro, chopped',
        '1 small jalapeño, minced',
        'Salt to taste'
      ],
      instructions:
          '1. Mash the avocados in a bowl. \n2. Add lime juice, onion, cilantro, and jalapeño. \n3. Stir until well combined. \n4. Season with salt.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Recipe Book 🍳'),
        backgroundColor: Colors.amber,
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: ListTile(
              title: Text(recipe.title),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Navigate to DetailsScreen and pass the selected recipe
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailsScreen(recipe: recipe),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}