enum UserType {
  student,
  staff,
}

extension UserTypeExtension on UserType {
  String get displayName {
    switch (this) {
      case UserType.student:
        return 'Student';
      case UserType.staff:
        return 'Staff';
    }
  }
}

