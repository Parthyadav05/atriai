import 'package:flutter/material.dart';
import '../models/kundali_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

/// A beautifully styled tile for displaying individual planet information.
class PlanetTile extends StatelessWidget {
  final Planet planet;
  final bool isExpanded;
  final VoidCallback? onTap;

  const PlanetTile({
    super.key,
    required this.planet,
    this.isExpanded = false,
    this.onTap,
  });

  Color get _planetColor => AppColors.planetColors[planet.name] ?? AppColors.primary;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        child: AnimatedContainer(
          duration: AppTheme.animationFast,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant,
            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            border: Border.all(
              color: isExpanded
                  ? _planetColor.withOpacity(0.5)
                  : (isDark ? AppColors.darkBorder : AppColors.borderLight),
              width: isExpanded ? 1.5 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(isDark),
              if (isExpanded) ...[
                const SizedBox(height: 12),
                _buildExpandedDetails(isDark),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isDark) {
    return Row(
      children: [
        // Planet Icon/Indicator
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: _planetColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
          ),
          child: Center(
            child: Text(
              planet.abbreviation,
              style: AppTextStyles.titleMedium.copyWith(
                color: _planetColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Planet Name and Sign
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    planet.name,
                    style: AppTextStyles.titleSmall.copyWith(
                      color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                    ),
                  ),
                  if (planet.isRetrograde) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.warning.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'R',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.warning,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 2),
              Text(
                'in ${KundaliData.getSignName(planet.sign)}',
                style: AppTextStyles.bodySmall.copyWith(
                  color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),

        // House and Degree
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'House ${planet.house}',
              style: AppTextStyles.labelMedium.copyWith(
                color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '${planet.degree.toStringAsFixed(1)}°',
              style: AppTextStyles.caption.copyWith(
                color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildExpandedDetails(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
      ),
      child: Column(
        children: [
          _buildDetailRow(
            'Sign',
            KundaliData.getSignName(planet.sign),
            isDark,
          ),
          const SizedBox(height: 8),
          _buildDetailRow(
            'House',
            '${planet.house}',
            isDark,
          ),
          const SizedBox(height: 8),
          _buildDetailRow(
            'Degree',
            '${planet.degree.toStringAsFixed(2)}°',
            isDark,
          ),
          if (planet.isRetrograde) ...[
            const SizedBox(height: 8),
            _buildDetailRow(
              'Motion',
              'Retrograde',
              isDark,
              valueColor: AppColors.warning,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, bool isDark, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.labelMedium.copyWith(
            color: valueColor ?? (isDark ? AppColors.darkTextPrimary : AppColors.textPrimary),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

/// A compact horizontal planet chip for quick display.
class PlanetChip extends StatelessWidget {
  final Planet planet;
  final VoidCallback? onTap;

  const PlanetChip({
    super.key,
    required this.planet,
    this.onTap,
  });

  Color get _planetColor => AppColors.planetColors[planet.name] ?? AppColors.primary;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: _planetColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            border: Border.all(
              color: _planetColor.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                planet.abbreviation,
                style: AppTextStyles.labelMedium.copyWith(
                  color: _planetColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (planet.isRetrograde) ...[
                const SizedBox(width: 4),
                Text(
                  '(R)',
                  style: AppTextStyles.caption.copyWith(
                    color: _planetColor.withOpacity(0.7),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// A grid display for all planets.
class PlanetGrid extends StatefulWidget {
  final List<Planet> planets;

  const PlanetGrid({
    super.key,
    required this.planets,
  });

  @override
  State<PlanetGrid> createState() => _PlanetGridState();
}

class _PlanetGridState extends State<PlanetGrid> {
  int? _expandedIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: widget.planets.asMap().entries.map((entry) {
        final index = entry.key;
        final planet = entry.value;

        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: PlanetTile(
            planet: planet,
            isExpanded: _expandedIndex == index,
            onTap: () {
              setState(() {
                _expandedIndex = _expandedIndex == index ? null : index;
              });
            },
          ),
        );
      }).toList(),
    );
  }
}
