import 'dart:async';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier{

  final Box<Task> _taskBox=Hive.box<Task>('taskBox');

  bool isSaving=false;

  List<Task> get tasks=>_taskBox.values.toList();

  String searchQuery="";
  String filterStatus="All";

  Timer? _debounce;


  /// CREATE TASK
  Future<void> addTask(Task task)async{

    if(isSaving)return;

    isSaving=true;
    notifyListeners();

    await Future.delayed(const Duration(seconds:2));

    await _taskBox.add(task);

    isSaving=false;
    notifyListeners();
  }


  /// UPDATE TASK
  Future<void> updateTask(int index,Task updatedTask)async{

    if(isSaving)return;

    isSaving=true;
    notifyListeners();

    await Future.delayed(const Duration(seconds:2));

    await _taskBox.putAt(index,updatedTask);

    isSaving=false;
    notifyListeners();
  }


  /// DELETE TASK
  Future<void> deleteTask(int index)async{

    await _taskBox.deleteAt(index);

    notifyListeners();
  }


  /// DEBOUNCED SEARCH FUNCTION
  void updateSearchQuery(String query){

    if(_debounce?.isActive??false)_debounce!.cancel();

    _debounce=Timer(const Duration(milliseconds:300),(){

      searchQuery=query.toLowerCase();

      notifyListeners();

    });
  }


  /// FILTER FUNCTION
  void updateFilterStatus(String status){

    filterStatus=status;

    notifyListeners();
  }


  /// FILTERED TASK LIST
  List<Task> get filteredTasks{

    List<Task> filtered=tasks;

    if(filterStatus!="All"){

      filtered=filtered.where((task)=>task.status==filterStatus).toList();

    }

    if(searchQuery.isNotEmpty){
      filtered=filtered.where((task)=>
          task.title.toLowerCase().contains(searchQuery)
      ).toList();

    }
    return filtered;
  }

  /// CHECK BLOCKED STATUS
  bool isTaskBlocked(Task task){
    if(task.blockedBy==null)return false;

    try{
      final blockingTask=tasks.firstWhere((t)=>t.title==task.blockedBy);

      return blockingTask.status!="Done";

    }catch(_){

      return false;
    }

  }
}