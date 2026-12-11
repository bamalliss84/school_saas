import 'package:flutter/material.dart';

enum AppVisualRole { teacher, student, parent }

abstract final class RoleVisualTokens {
  // Each role has its own accent so a user always knows which app is open.
  static const teacher = Color(0xff185fa5); // blue: focused and practical
  static const student = Color(0xff534ab7); // purple: lively
  static const parent = Color(0xff0f6e56); // Saffi teal: calm and trusted

  static const teacherDeep = Color(0xff0c447c);
  static const studentDeep = Color(0xff3c3489);
  static const parentDeep = Color(0xff085041);

  static AppVisualRole? fromRole(String? role) => switch (role) {
        'teacher' => AppVisualRole.teacher,
        'student' => AppVisualRole.student,
        'parent' => AppVisualRole.parent,
        _ => null,
      };

  static Color accent(AppVisualRole role) => switch (role) {
        AppVisualRole.teacher => teacher,
        AppVisualRole.student => student,
        AppVisualRole.parent => parent,
      };

  static Color softSurface(AppVisualRole role) =>
      accent(role).withOpacity(.08);
}
