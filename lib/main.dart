import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/workout_data.dart';
import 'pages/home_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => WorkoutData(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

@override 
Widget build(BuildContext context){
  return ChangeNotifierProvider(
    create: (context) => WorkoutData(),
    child: const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomePage(),
  )
  
  );
}
 
    
}

