// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Notes {
  final String title;
  Notes({
    required this.title,
  });

  Notes copyWith({
    String? title,
  }) {
    return Notes(
      title: title ?? this.title,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'title': title,
    };
  }

  factory Notes.fromMap(Map<String, dynamic> map) {
    return Notes(
      title: map['title'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Notes.fromJson(String source) => Notes.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Notes(title: $title)';

  @override
  bool operator ==(covariant Notes other) {
    if (identical(this, other)) return true;
  
    return 
      other.title == title;
  }

  @override
  int get hashCode => title.hashCode;
}
