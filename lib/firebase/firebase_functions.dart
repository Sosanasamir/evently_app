import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/task_model.dart';
import 'package:evently/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseFunctions {
  static CollectionReference<TaskModel> getTasksCollection() {
    return FirebaseFirestore.instance
        .collection('Tasks')
        .withConverter<TaskModel>(
          fromFirestore: ((snapshot, _) {
            // retun objet
            return TaskModel.fromJson(snapshot.data()!);
          }),
          toFirestore: (value, _) {
            // return map
            return value.toJson();
          },
        );
  }

  static CollectionReference<UserModel> getUsersCollection() {
    return FirebaseFirestore.instance
        .collection('Users')
        .withConverter<UserModel>(
          fromFirestore: ((snapshot, _) {
            // retun objet
            return UserModel.fromJson(snapshot.data()!);
          }),
          toFirestore: (value, _) {
            // return map
            return value.toJson();
          },
        );
  }

  static Stream<QuerySnapshot<TaskModel>> getTasksStream({String? category}) {
    var collection = getTasksCollection();
    var data;
    if (category != null) {
      data = collection
          .where('userId', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
          .where('category', isEqualTo: category)
          .snapshots();
    } else {
      data = collection
          .where('userId', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
          .snapshots();
    }
    return data;
  }

  static Stream<QuerySnapshot<TaskModel>> getFavoriteTasks() {
    var collection = getTasksCollection().where(
      'userId',
      isEqualTo: FirebaseAuth.instance.currentUser!.uid,
    );
    var data;
    data = collection.where('isFavorite', isEqualTo: true).snapshots();
    return data;
  }

  static Future<QuerySnapshot<TaskModel>> getTasks(String? category) async {
    var collection = getTasksCollection();
    QuerySnapshot<TaskModel> data;
    if (category != null) {
      data = await collection.where('category', isEqualTo: category).get();
    } else {
      data = await collection.get();
    }
    return data;
  }

  static Future<void> updateTask(TaskModel task) {
    var collection = getTasksCollection();
    var docRef = collection.doc(task.id);
    return docRef.update(task.toJson());
  }

  static Future<void> deleteTask(TaskModel task) {
    var collection = getTasksCollection();
    var docRef = collection.doc(task.id);
    return docRef.delete();
  }

  static Future<void> createTask(TaskModel task) {
    var collection = getTasksCollection();
    var docRef = collection.doc(); // create document reference with auto id
    task.id = docRef.id; // assign the auto id to the task model
    return docRef.set(task);
  }

  static Future<void> login(
    String email,
    String password, {
    required Function onSuccess,
    required Function(String) onError,
  }) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // if (credential.user != null) {
      //   await credential.user!.reload();
      //   final user = FirebaseAuth.instance.currentUser;

      //   if (user != null) {

      onSuccess();
      //       if (user.emailVerified) {
      //   } else {
      //     onError('Your email is not verified yet. Please check your inbox.');

      //     await user.sendEmailVerification();
      //   }
      // } else {
      //   onError('User data not found.');
      // }
      // }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        onError('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        onError('Wrong password provided for that user.');
      } else {
        onError(e.message ?? e.code);
      }
    } catch (e) {
      onError(e.toString());
    }
  }

  static Future<void> saveUser(UserModel user) {
    var collectio = getUsersCollection();
    var docRef = collectio.doc(user.id);
    return docRef.set(user);
  }

  static Future<void> createUser(
    String email,
    String password,
    String name,
    String nid, {
    required Function onSuccess,
    required Function onError,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      await saveUser(
        UserModel(email: email, name: name, nid: nid, id: credential.user!.uid),
      );
      onSuccess();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        onError('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        onError('The account already exists for that email.');
      } else {
        onError(e.code);
      }
    } catch (e) {
      onError(e.toString());
    }
  }

  static Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }

 static Future<UserModel?> readUser() async {
    var collection = getUsersCollection();
    DocumentSnapshot<UserModel> data = await collection
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .get();
    return data.data();
  }
}
