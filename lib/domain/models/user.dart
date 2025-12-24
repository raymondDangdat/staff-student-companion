import 'package:equatable/equatable.dart';
import 'user_type.dart';

class User extends Equatable {
  final String id;
  final String email;
  final String name;
  final UserType userType;

  const User({
    required this.id,
    required this.email,
    required this.name,
    required this.userType,
  });

  @override
  List<Object?> get props => [id, email, name, userType];
}

