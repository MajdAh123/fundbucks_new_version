import 'package:fundbucks/app/utils/constant.dart';
import 'package:timezone/standalone.dart' as tz;
import 'package:collection/collection.dart';
class Alert {
  int? id;
  String? title;
  String? description;
  String? image;
  DateTime? deleteAt;

  Alert({this.id, this.title, this.description,this.image, this.deleteAt});

  @override
  String toString() {
    return 'Alert(id: $id, title: $title, description: $description, image: $image, deletedAt: $deleteAt)';
  }

  factory Alert.fromJson(Map<String, dynamic> json) => Alert(
        id: json['id'] as int?,
        title: json['title'] as String?,
        description: json['description'] as String?,
        image: json['image'] as String?,
        deleteAt: json['delete_at'] == null
            ? null
            : tz.TZDateTime.parse(
                kuwaitTimezoneLocation, json['delete_at'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'image': image,
      };

  Alert copyWith({
    int? id,
    String? title,
    String? description,
    String? image
  }) {
    return Alert(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      image: image ?? this.image,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    if (other is! Alert) return false;
    final mapEquals = const DeepCollectionEquality().equals;
    return mapEquals(other.toJson(), toJson());
  }

  @override
  int get hashCode => id.hashCode ^ title.hashCode ^ description.hashCode ^ image.hashCode;
}
