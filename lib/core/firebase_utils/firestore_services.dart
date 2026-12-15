import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app_c21/models/event_data_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class FirestoreServices {
  static String? get _currentUserId => FirebaseAuth.instance.currentUser?.uid;

  /// 1- Firebase
  /// 2- Firestore
  /// CRUD

  static CollectionReference<EventDataModel> _getCollectionRef() {
    return FirebaseFirestore.instance
        .collection(EventDataModel.COLLECTION_NAME)
        .withConverter<EventDataModel>(
          fromFirestore: (snapshot, _) =>
              EventDataModel.fromFirestore(snapshot.data()!),
          toFirestore: (data, _) => data.toFirestore(),
        );

    /// Converter --> Json --> Dart Object

    /// toFirestore --> Json
    /// fromFirestore --> Json
  }

  /// write data to firestore [Create]
  static Future<bool> addNewEvent(EventDataModel data) async {
    try {
      var collectionRef = _getCollectionRef();
      var docRef = collectionRef.doc();
      data.eventID = docRef.id;
      data.userID = _currentUserId;
      await docRef.set(data);
      return Future.value(true);
    } catch (error) {
      return Future.value(false);
    }
  }

  /// read data from firestore [Read]
  static Future<List<EventDataModel>> getDataFromFirestore(
    String categoryID,
  ) async {
    final collectionRef = _getCollectionRef()
        .where("userID", isEqualTo: _currentUserId)
        .where("categoryID", isEqualTo: categoryID);
    final data = await collectionRef.get();

    List<EventDataModel> events = [];

    for (var element in data.docs) {
      events.add(element.data());
    }
    return events;
  }

  /// read data from firestore [Read]
  static Stream<QuerySnapshot<EventDataModel>> getStreamDataFromFirestore(
    String categoryID,
  ) {
    final collectionRef = _getCollectionRef()
        .where("userID", isEqualTo: _currentUserId)
        .where("categoryID", isEqualTo: categoryID);
    return collectionRef.snapshots();
  }

  /// read data from firestore [Read]
  static Stream<QuerySnapshot<EventDataModel>>
  getStreamFavoriteDataFromFirestore() {
    final collectionRef = _getCollectionRef()
        .where("userID", isEqualTo: _currentUserId)
        .where("isFavorite", isEqualTo: true);
    return collectionRef.snapshots();
  }

  /// delete data from firestore [Delete]
  static Future<bool> deleteDataFromFirestore(String eventID) async {
    try {
      var collectionRef = _getCollectionRef();
      await collectionRef.doc(eventID).delete();
      return true;
    } catch (error) {
      return false;
    }
  }

  /// update data from firestore [Update]
  static Future<bool> updateDataFromFirestore(EventDataModel data) async {
    try {
      var collectionRef = _getCollectionRef();
      await collectionRef.doc(data.eventID).update(data.toFirestore());
      return true;
    } catch (error) {
      return false;
    }
  }
}
