import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

/// A consistent label-value pair display widget.
class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  final Color? iconColor;
  final bool showDivider;
  final Widget? trailing;

  const InfoRow({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.iconColor,
    this.showDivider = false,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 18,
                  color: iconColor ?? AppColors.primary,
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  label,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              if (trailing != null)
                trailing!
              else
                Text(
                  value,
                  style: AppTextStyles.labelLarge.copyWith(
                    color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                  ),
                ),
            ],
          ),
        ),
        if (showDivider)
          Divider(
            height: 1,
            color: isDark ? AppColors.darkBorder : AppColors.borderLight,
          ),
      ],
    );
  }
}

/// A horizontal row of info items, useful for compact displays.
class InfoRowHorizontal extends StatelessWidget {
  final List<InfoItem> items;
  final MainAxisAlignment alignment;

  const InfoRowHorizontal({
    super.key,
    required this.items,
    this.alignment = MainAxisAlignment.spaceAround,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: alignment,
      children: items.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;

        return Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              border: index < items.length - 1
                  ? Border(
                      right: BorderSide(
                        color: isDark ? AppColors.darkBorder : AppColors.borderLight,
                        width: 1,
                      ),
                    )
                  : null,
            ),
            child: Column(
              children: [
                if (item.icon != null)
                  Icon(
                    item.icon,
                    size: 18,
                    color: item.iconColor ?? AppColors.primary,
                  ),
                const SizedBox(height: 4),
                Text(
                  item.label,
                  style: AppTextStyles.caption.copyWith(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 2),
                Text(
                  item.value,
                  style: AppTextStyles.labelLarge.copyWith(
                    color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

/// Data class for horizontal info row items.
class InfoItem {
  final String label;
  final String value;
  final IconData? icon;
  final Color? iconColor;

  const InfoItem({
    required this.label,
    required this.value,
    this.icon,
    this.iconColor,
  });
}

/// A decorative info badge for highlighting key information.
class InfoBadge extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;

  const InfoBadge({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = backgroundColor ??
        (isDark ? AppColors.darkSurfaceVariant : AppColors.primarySurface);
    final txtColor = textColor ??
        (isDark ? AppColors.darkTextPrimary : AppColors.primary);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: txtColor),
            const SizedBox(width: 6),
          ],
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.caption.copyWith(
                  color: txtColor.withOpacity(0.7),
                ),
              ),
              Text(
                value,
                style: AppTextStyles.labelMedium.copyWith(
                  color: txtColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
