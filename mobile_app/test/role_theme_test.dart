import 'package:flutter_test/flutter_test.dart';
import 'package:school_saas_mobile/core/design_system/app_theme.dart';
import 'package:school_saas_mobile/core/design_system/role_visual_tokens.dart';
import 'package:school_saas_mobile/core/design_system/tokens.dart';
import 'package:school_saas_mobile/core/preferences/font_preferences.dart';

void main() {
  test('each role maps to its own accent', () {
    expect(RoleVisualTokens.fromRole('parent'), AppVisualRole.parent);
    expect(RoleVisualTokens.fromRole('student'), AppVisualRole.student);
    expect(RoleVisualTokens.fromRole('teacher'), AppVisualRole.teacher);
    expect(RoleVisualTokens.fromRole('school_admin'), isNull);
    expect(RoleVisualTokens.fromRole(null), isNull);
    final colors = {
      RoleVisualTokens.parent,
      RoleVisualTokens.student,
      RoleVisualTokens.teacher,
    };
    expect(colors.length, 3, reason: 'roles must be visually distinct');
  });

  test('theme primary follows the selected role exactly', () {
    const font = AppFont.ibmPlexSansArabic;
    for (final role in AppVisualRole.values) {
      expect(buildAppTheme(font, role: role).colorScheme.primary,
          RoleVisualTokens.accent(role));
    }
    expect(buildAppTheme(font).colorScheme.primary, AppColors.primary);
  });

  test('IBM Plex Sans Arabic is the default font with readable sizes', () {
    final theme = buildAppTheme(AppFont.values.first);
    expect(AppFont.values.first, AppFont.ibmPlexSansArabic);
    expect(theme.textTheme.bodyLarge?.fontFamily, 'IBMPlexSansArabic');
    expect(theme.textTheme.bodyLarge?.fontSize, 16);
    expect(theme.textTheme.bodyMedium?.fontSize, 15);
    expect(theme.textTheme.bodySmall!.fontSize! >= 13, isTrue);
  });
}
