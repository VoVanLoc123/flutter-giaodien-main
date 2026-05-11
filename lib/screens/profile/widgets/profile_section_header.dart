import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

class ProfileSectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onEdit;
  final bool showArrow;
  final VoidCallback? onTap;

  const ProfileSectionHeader({
    super.key,
    required this.title,
    this.onEdit,
    this.showArrow = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 16, 12),
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimaryColor,
              ),
            ),
            if (onEdit != null && !showArrow)
              IconButton(
                icon: const Icon(
                  Icons.edit_outlined,
                  color: AppTheme.primaryColor,
                  size: 20,
                ),
                onPressed: onEdit,
                constraints: const BoxConstraints(),
                padding: EdgeInsets.zero,
              ),
            if (showArrow)
              const Icon(
                Icons.chevron_right,
                color: AppTheme.textSecondaryColor,
              ),
          ],
        ),
      ),
    );
  }
}
