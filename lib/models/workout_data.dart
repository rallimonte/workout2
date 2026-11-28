import 'package:flutter/material.dart';

import 'exercise.dart';
import 'workout.dart';

class WorkoutData extends ChangeNotifier {

/*
Workout Data Struktur

- Diese Liste enthält alle Workouts
- Jedes Worktout hat einen Namen und eine Liste mit exercises


*/

  List<Workout> workoutlist = [
    // default workout
    Workout(
      name: "upper body",
      exercises:[
        Exercise(
          name: "biceps curls",
          weight: "20",
          reps:"10",
          sets: "3",
        ),
      ],
    )  // Workout
  ];

  // get the list of workouts
  List<Workout> getWorkoutlist(){
    return workoutlist;
  }

  // add a workout
  void addWorkout(String name){
    // add new workout with a blanklist of execises
    workoutlist.add(Workout(name: name, exercises: []));
    notifyListeners();
  }

  // add an exercise to a workout
  void addExecise(String workoutname, String execisename, String weight, String reps, String sets){
    // find the relevant workout
    Workout relevantWorkout = getRelevantWorkout(workoutname);

    relevantWorkout.exercises.add(
      Exercise(name: execisename,
      weight: weight,
      reps: reps,
      sets: sets)
    );

    notifyListeners();
  }

  // check off exercide
  void checkoffExercise(String workoutname, String exercisename){
    // fine the relevant workout and exercise
    Exercise relevantExercise = getRelevantExercise(workoutname, exercisename);

    // check off boolean to swho user that completet exercise
    relevantExercise.iscompleted = !relevantExercise.iscompleted;

    notifyListeners();
  }

  // get the lenght of a given workout
  int numberOfExecisesInWorkout(String workoutname){
    Workout relevantWorkout = getRelevantWorkout(workoutname);
    return relevantWorkout.exercises.length;
  }

  // return relevant workout object , given a workout name
  Workout getRelevantWorkout(String workoutname){
    Workout relevantWorkout =
    workoutlist.firstWhere((workout) => workout.name == workoutname);
    return relevantWorkout;
  }

  // return relevant exercise object, given a workout name an exercise name
  Exercise getRelevantExercise(String workoutname, String execisename){
    // find relevan workout first
    Workout relevantWorkout = getRelevantWorkout(workoutname);

    return relevantWorkout.exercises.firstWhere((exercise) => exercise.name == execisename);
  }
}
