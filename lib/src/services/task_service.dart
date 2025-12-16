
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myapp/src/data/models/task.dart';

class TaskService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  late CollectionReference _tasksCollection;

  void init(String uid) {
    _tasksCollection = _firestore.collection('users').doc(uid).collection('tasks');
  }

  Stream<List<Task>> getTasks(String uid) {
    init(uid);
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

  Future<void> deleteTask(String id) {
    return _tasksCollection.doc(id).delete();
  }
}
