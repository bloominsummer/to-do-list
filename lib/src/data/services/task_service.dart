import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myapp/src/data/models/task.dart';

class TaskService {
  final String userId;
  late final CollectionReference _tasksCollection;

  TaskService(this.userId) {
    _tasksCollection = FirebaseFirestore.instance.collection('users').doc(userId).collection('tasks');
  }

  Stream<List<Task>> getTasks() {
    return _tasksCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Task.fromFirestore(doc)).toList();
    });
  }

  Future<void> addTask(Task task) {
    return _tasksCollection.add(task.toFirestore());
  }

  Future<void> updateTask(Task task) {
    return _tasksCollection.doc(task.id).update(task.toFirestore());
  }

  Future<void> deleteTask(String taskId) {
    return _tasksCollection.doc(taskId).delete();
  }
}
