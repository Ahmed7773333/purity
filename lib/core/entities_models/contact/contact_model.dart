import 'package:purity/core/entities_models/contact/contact.dart';

class ContactModel extends Contact {
  const ContactModel({
    required super.id,
    required super.type,
    required super.value,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'type': type,
      'value': value,
    };
  }

  factory ContactModel.fromJson(Map<String, dynamic> json) {
    return ContactModel(
      id: int.parse(json['id'].toString()),
      type: json['type'],
      value: json['value'],
    );
  }
}
