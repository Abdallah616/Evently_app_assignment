class EventDataModel {
  static String get COLLECTION_NAME => '"EventsCollection"';

  String? eventID;
  String? userID;
  String categoryID;
  String title;
  String description;
  bool isFavorite;
  DateTime selectedDate;

  EventDataModel({
    this.eventID,
    this.userID,
    required this.title,
    required this.categoryID,
    required this.description,
    required this.selectedDate,
    this.isFavorite = false,
  });

  /// server side --> json formate
  /// key -- string
  /// value -- dynamic

  /// Constructor special type of function
  /// don't have return
  factory EventDataModel.fromFirestore(Map<String, dynamic> data) {
    return EventDataModel(
      eventID: data['eventID'],
      userID: data['userID'],
      categoryID: data['categoryID'],
      title: data['title'],
      description: data['description'],
      isFavorite: data['isFavorite'],
      selectedDate: DateTime.fromMillisecondsSinceEpoch(data['selectedDate']),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'eventID': eventID,
      'userID': userID,
      'categoryID': categoryID,
      'title': title,
      'description': description,
      'isFavorite': isFavorite,
      'selectedDate': selectedDate.millisecondsSinceEpoch,
    };
  }
}
