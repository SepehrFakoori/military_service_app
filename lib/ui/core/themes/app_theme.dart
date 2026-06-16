import 'package:flutter/material.dart';
import 'package:soldier_assistant_application/ui/core/themes/app_colors.dart';
import 'package:soldier_assistant_application/ui/core/themes/app_text_theme.dart';
import 'package:soldier_assistant_application/ui/core/themes/theme_colors.dart';

/// Easy access to application theme using `AppTheme.light()`
class AppTheme {
  static ThemeData light() => _buildTheme(lightAppColors, Brightness.light);

  static ThemeData dark() => _buildTheme(darkAppColors, Brightness.dark);

  /// Returns the [ThemeData] for light theme using `AppTheme.light()`
  static ThemeData _buildTheme(AppColors colors, Brightness brightness) {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: colors.primary,
      brightness: brightness,
    );

    return ThemeData(
      scaffoldBackgroundColor: colors.background,
      useMaterial3: true,

      fontFamily: AppTextTheme.fontFamily,
      textTheme: AppTextTheme.textTheme,

      colorScheme: colorScheme,
      extensions: [colors],

      inputDecorationTheme: InputDecorationThemeData(
        floatingLabelBehavior: .always,
        filled: true,
        fillColor: colors.surface,
        border: OutlineInputBorder(
          borderRadius: .circular(12),
          borderSide: BorderSide(color: colors.border, style: .solid),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(12),
          borderSide: BorderSide(color: colors.secondary, style: .solid),
        ),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {}
          return colors.textSecondary;
        }),
        trackColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Color(0xff8a6e2e);
          }
          return Color(0xff3a403a);
        }),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(8),
            ),
          ),
          side: WidgetStatePropertyAll<BorderSide>(
            BorderSide(color: colors.border, width: 2, style: .solid),
          ),
          padding: WidgetStatePropertyAll<EdgeInsets>(
            EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          ),
          minimumSize: WidgetStatePropertyAll(Size.fromHeight(48)),
          alignment: .center,
          backgroundColor: WidgetStatePropertyAll<Color>(Colors.transparent),
          foregroundColor: WidgetStatePropertyAll<Color>(colors.textPrimary),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(8),
            ),
          ),
          padding: WidgetStatePropertyAll<EdgeInsets>(
            EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          ),
          minimumSize: WidgetStatePropertyAll(Size.fromHeight(48)),
          alignment: .center,
          backgroundColor: WidgetStateColor.resolveWith((states) {
            final color = switch (states) {
              _ when states.contains(WidgetState.disabled) =>
                colors.surfaceVariant,
              _ => colors.primary,
            };
            return color;
          }),
          foregroundColor: WidgetStateColor.resolveWith((states) {
            final color = switch (states) {
              _ when states.contains(WidgetState.disabled) =>
                colors.textDisabled,
              _ => colors.textPrimary,
            };
            return color;
          }),
        ),
      ),

      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          side: WidgetStateBorderSide.resolveWith((states) {
            final color = switch (states) {
              _ when states.contains(WidgetState.pressed) => colors.secondary,
              _ => colors.surfaceVariant,
            };
            return BorderSide(color: color, style: .solid);
          }),
          backgroundColor: WidgetStatePropertyAll(colors.background),
          foregroundColor: WidgetStateColor.resolveWith((states) {
            final color = switch (states) {
              _ when states.contains(WidgetState.pressed) => colors.secondary,
              _ => colors.textPrimary,
            };
            return color;
          }),
        ),
      ),

      iconTheme: IconThemeData(color: colors.textPrimary),

      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          fixedSize: WidgetStatePropertyAll<Size>(Size.fromHeight(40)),
          minimumSize: WidgetStatePropertyAll<Size>(Size(96, 40)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          ),
          padding: WidgetStatePropertyAll<EdgeInsets>(
            EdgeInsets.symmetric(horizontal: 8),
          ),
        ),
      ),

      bottomSheetTheme: BottomSheetThemeData(
        showDragHandle: true,
        dragHandleColor: colors.secondary,
        clipBehavior: .antiAlias,
        modalBackgroundColor: colors.surface,
        backgroundColor: colors.surface,
        modalElevation: 0.5,
        elevation: 0.5,
        constraints: BoxConstraints(maxWidth: 640),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      ),

      dividerTheme: DividerThemeData(color: colors.border),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        refreshBackgroundColor: colors.background,
      ),

      cardTheme: CardThemeData(color: colors.background),

      chipTheme: ChipThemeData(labelStyle: AppTextTheme.textTheme.labelLarge),

      datePickerTheme: DatePickerThemeData(
        todayBackgroundColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.secondary;
          }
          return colors.secondary.withValues(alpha: 0.2);
        }),
        todayBorder: .none,
        dayBackgroundColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.secondary;
          }
          return Colors.transparent;
        }),
        dayForegroundColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colors.textDisabled;
          }
          return colors.textPrimary;
        }),
        yearBackgroundColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors.secondary;
          }
          return Colors.transparent;
        }),
        yearForegroundColor: WidgetStatePropertyAll<Color>(colors.textPrimary),
      ),
    );
  }
}
