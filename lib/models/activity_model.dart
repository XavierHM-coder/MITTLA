class ActivityModel {

  final int day;

  final String id;

  final String title;

  final String description;

  final String location;

  final String month;

  final String category;

  final double x;

  final double y;

  ActivityModel({

    required this.day,

    required this.id,

    required this.title,

    required this.description,

    required this.location,

    required this.month,

    required this.category,

    required this.x,

    required this.y,
  });

  factory ActivityModel.fromMap(

    Map<String, dynamic> map,

    String documentId,

  ) {

    return ActivityModel(

      id: documentId,

      day: map['day'] ?? 1,

      title: map['title'] ?? '',

      description:
          map['description'] ?? '',

      location:
          map['location'] ?? '',

      month: map['month'] ?? '',

      category:
          map['category'] ?? '',

      x: (map['x'] ?? 0).toDouble(),

      y: (map['y'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {

    return {

      'day': day,

      'title': title,

      'description': description,

      'location': location,

      'month': month,

      'category': category,

      'x': x,

      'y': y,
    };
  }
}