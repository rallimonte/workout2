import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/workout_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<WorkoutData>(
      builder: (context, value, child)=> Scaffold(
         appBar:  AppBar(
          title: Text('Workout Tracker'),
         ),
         body: ListView.builder(
          itemCount: 3,
          itemBuilder: (context,index) => ListTile(
            title: Text('loll'),
          ),
         ),
      ), 
    );
      
        }
  }
