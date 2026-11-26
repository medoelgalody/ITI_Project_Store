import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter_first_project/cubit_tasks/task.dart';


class Firebasedb {
  static final _db = FirebaseFirestore.instance;
  static const usersCollectionName ="users";
  static const tasksCollectionName ="tasks";

  static final tasksCollectionRef = _db
      .collection(usersCollectionName)
      .doc( FirebaseAuth.instance.currentUser?.uid)
      .collection(tasksCollectionName);

  // getTasks
  static Stream<List<Task>> getTasks(){
    final tasksDataStream = tasksCollectionRef.snapshots();

    Stream<List<Task>> tasksStream = tasksDataStream.map((quearySnapshot){
      final tasksDocs = quearySnapshot.docs;
      final List<Task> tasks =[];
      for (final doc in tasksDocs){
        final taskMap = doc.data();
        final task =Task.formMap(taskMap);
        tasks.add(task);
      }
      return tasks;
    });
    return tasksStream;
  }

  // addTask
  static Future<void> addTask(Task task) async {
    final int taskId = task.id;
    final docRef = tasksCollectionRef.doc(taskId.toString());
    await docRef.set(task.toMap());
  }

  // updateTask
  static Future<void> updateTask(Task task) async {
    await tasksCollectionRef.doc(task.id.toString()).update(task.toMap());
    // await tasksCollectionRef.doc(task.id).update(task.toMap());
  }

  // deleteTask
  static Future<void> deleteTask(Task task) async {
    await tasksCollectionRef.doc(task.id.toString()).delete();
    // await tasksCollectionRef.doc(task.id).delete();
  }

  // deleteAllTask
  static Future<void> deleteAllTask(Task task) async {
    final tasksSnapshot = await tasksCollectionRef.get();
    for (final doc in tasksSnapshot.docs){
      await doc.reference.delete();
    }
  }

}