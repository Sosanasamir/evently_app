import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/firebase/firebase_functions.dart';
import 'package:evently/models/task_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class HomePageProvider extends ChangeNotifier {
  int selectedCategoryIndex = 0;
  List<String> categories = [
    'all',
    'sport',
    'birthday',
    'book',
    'exhibition',
    'meeting',
  ];

  List<TaskModel> taskss = [];

  // Future<void> getTasks() async {
  //   QuerySnapshot<TaskModel> data;
  //   if (selectedCategoryIndex != 0) {
  //     data = await FirebaseFunctions.getTasks(
  //       categories[selectedCategoryIndex],
  //     );
  //   } else {
  //     data = await FirebaseFunctions.getTasks(null);
  //   }
  //   taskss = data.docs.map((e) => e.data()).toList();
  //   notifyListeners();
  // }

  updateTask(TaskModel task) async {
    await FirebaseFunctions.updateTask(task);
  }

  StreamSubscription<QuerySnapshot<TaskModel>>? _taskStreamSub;

  void getTaskStream() {
    _taskStreamSub?.cancel();

    String? category;
    if (selectedCategoryIndex != 0) {
      category = categories[selectedCategoryIndex];
    }

    _taskStreamSub = FirebaseFunctions.getTasksStream(category: category)
        .listen((event) {
          for (var doc in event.docs) {
            print(doc.data().toJson());
          }
          taskss = event.docs.map((e) => e.data()).toList();
          notifyListeners();
        });
  }

  void changeCategory(int index) {
    selectedCategoryIndex = index;
    getTaskStream();
    notifyListeners();
  }

  @override
  void dispose() {
    _taskStreamSub?.cancel();
    super.dispose();
  }
}
