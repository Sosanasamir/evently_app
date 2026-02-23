class TaskModel {
  String id;
  String title;
  String description;
  int date;
  bool isFavorite;
  String category;
  String userId;

  TaskModel({
    this.id = '', //auto
    required this.title,
    required this.description,
    required this.date,
    this.isFavorite = false,
    required this.category,
    required this.userId,
  });

  TaskModel.fromJson(Map<String, dynamic> json)
    : this(
        id: json["id"] ?? '',
        title: json["title"] ?? '',
        description: json["description"] ?? '',
        date: json["date"] ?? 0,
        isFavorite: json["isFavorite"] ?? false,
        category: json["category"] ?? '',
        userId: json['userId'],
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date,
      'isFavorite': isFavorite,
      'category': category,
      'userId': userId,
    };
  }
}
