import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_craft/core/common/app/theme/domain/entities/app_theme.dart';
import 'package:note_craft/core/common/app/theme/presentation/cubit/theme_cubit.dart';
import 'package:note_craft/core/common/widgets/custom_text.dart';
import 'package:note_craft/core/extensions/context_ext.dart';
import 'package:note_craft/core/extensions/double_ext.dart';
import 'package:note_craft/core/res/dynamic_fonts.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            _buildMenuItem(
              context,
              icon: Icons.home_outlined,
              title: 'Home',
              onTap: () => Navigator.pop(context),
            ),
            _buildThemeToggle(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final colorScheme = context.colorScheme;
    return Padding(
      padding: EdgeInsets.only(
        left: Dimensions.h16,
        bottom: Dimensions.h20,
        top: Dimensions.h8,
      ),
      child: CustomText(
        text: 'NoteCraft',
        color: colorScheme.primary,
        size: Dimensions.f20,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    final colorScheme = context.colorScheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        // borderRadius: BorderRadius.circular(Dimensions.r12),
        onTap: onTap,
        splashColor: colorScheme.primary.withAlpha(25),
        highlightColor: colorScheme.primary.withAlpha(12),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Dimensions.h16,
            vertical: Dimensions.h12,
          ),
          child: Row(
            children: [
              Icon(icon),
              Dimensions.h12.w,
              CustomText(
                text: title,
                size: Dimensions.f16,
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemeToggle(BuildContext context) {
    final colorScheme = context.colorScheme;
    final isDark = context.select(
      (ThemeCubit cubit) => cubit.state.appTheme == AppTheme.dark,
    );
    // Background for light theme switch row
    final switchRowBg = isDark
        ? Colors.transparent
        : colorScheme.surfaceContainerHighest.withValues(alpha: .5);

    // Border for dark mode switch
    final switchBorder = isDark
        ? Border.all(color: colorScheme.onSurfaceVariant.withValues(alpha: .3))
        : null;
    return Padding(
      padding: EdgeInsets.all(Dimensions.h16),
      child: Container(
        decoration: BoxDecoration(
          color: switchRowBg,
          borderRadius: BorderRadius.circular(Dimensions.r12),
          border: switchBorder,
        ),
        child: Material(
          borderRadius: BorderRadius.circular(Dimensions.r12),
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(Dimensions.r12),
            onTap: () => context.read<ThemeCubit>().toggleTheme(),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Dimensions.h16,
                vertical: Dimensions.h12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        isDark ? Icons.light_mode : Icons.dark_mode_outlined,
                      ),
                      Dimensions.h12.w,
                      CustomText(
                        text: isDark ? 'Light Theme' : 'Dark Theme',
                        size: Dimensions.f16,
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  Switch.adaptive(
                    value: isDark,
                    onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    thumbColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.selected)) {
                        return colorScheme.primary;
                      }
                      return null;
                    }),
                    trackColor: WidgetStateProperty.resolveWith((states) {
                      if (states.contains(WidgetState.selected)) {
                        return colorScheme.primaryContainer;
                      }
                      return colorScheme.surfaceContainerHighest;
                    }),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
