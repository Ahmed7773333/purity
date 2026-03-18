import 'package:equatable/equatable.dart';

class Contact extends Equatable {
  final int id;
  final String type;
  final String value;
  const Contact({
    required this.id,
    required this.type,
    required this.value,
  });

  @override
  List<Object?> get props => [];
}
