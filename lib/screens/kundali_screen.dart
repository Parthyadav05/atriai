import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/birth_details.dart';
import '../models/kundali_data.dart';
import '../services/astrology_api_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import '../widgets/kundali_chart.dart';
import '../widgets/section_card.dart';
import '../widgets/info_row.dart';
import '../widgets/planet_tile.dart';
import '../widgets/animated_chart_container.dart';

class KundaliScreen extends StatefulWidget {
  final BirthDetails birthDetails;

  const KundaliScreen({
    super.key,
    required this.birthDetails,
  });

  @override
  State<KundaliScreen> createState() => _KundaliScreenState();
}

class _KundaliScreenState extends State<KundaliScreen>
    with SingleTickerProviderStateMixin {
  final AstrologyApiService _apiService = AstrologyApiService();
  KundaliData? _kundaliData;
  bool _isLoading = true;
  String? _error;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );

    _fetchKundaliData();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _fetchKundaliData() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final data = await _apiService.fetchKundaliData(widget.birthDetails);
      setState(() {
        _kundaliData = data;
        _isLoading = false;
      });
      _animationController.forward();
    } catch (e) {
      String errorMsg = e.toString();
      // Check for sandbox mode error
      if (errorMsg.contains('sandbox') || errorMsg.contains('January')) {
        errorMsg = 'Prokerala free trial only allows January 1st dates.\n\nPlease use January 1st of any year to test the API.';
      }
      setState(() {
        _error = errorMsg;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      body: CustomScrollView(
        slivers: [
          // Custom App Bar
          _buildAppBar(isDark),

          // Content
          if (_isLoading)
            _buildLoadingState(isDark)
          else if (_error != null)
            _buildErrorState(isDark)
          else
            _buildContent(isDark),
        ],
      ),
    );
  }

  Widget _buildAppBar(bool isDark) {
    return SliverAppBar(
      expandedHeight: 0,
      floating: true,
      pinned: true,
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.surface,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.darkSurfaceVariant
                : AppColors.surfaceVariant,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.arrow_back,
            size: 20,
            color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
          ),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        'Your Kundali',
        style: AppTextStyles.titleLarge.copyWith(
          color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.refresh,
              size: 20,
              color: AppColors.primary,
            ),
          ),
          onPressed: _fetchKundaliData,
          tooltip: 'Refresh',
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildLoadingState(bool isDark) {
    return SliverFillRemaining(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated loading indicator
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: AppColors.goldGradient,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Center(
                child: SizedBox(
                  width: 32,
                  height: 32,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Generating Your Kundali',
              style: AppTextStyles.titleLarge.copyWith(
                color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Calculating planetary positions...',
              style: AppTextStyles.bodyMedium.copyWith(
                color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(bool isDark) {
    return SliverFillRemaining(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.errorLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.error_outline,
                  size: 40,
                  color: AppColors.error,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Unable to Generate Kundali',
                style: AppTextStyles.titleLarge.copyWith(
                  color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                _error ?? 'An unexpected error occurred',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _fetchKundaliData,
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('Try Again'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(bool isDark) {
    return SliverPadding(
      padding: const EdgeInsets.all(20),
      sliver: SliverList(
        delegate: SliverChildListDelegate([
          FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Birth Details Summary
                _buildBirthDetailsSummary(isDark),
                const SizedBox(height: 24),

                // Kundali Chart Section
                _buildChartSection(isDark),
                const SizedBox(height: 24),

                // Ascendant Info
                _buildAscendantInfo(isDark),
                const SizedBox(height: 24),

                // Planetary Positions
                _buildPlanetaryPositions(isDark),
                const SizedBox(height: 24),

                // House-Sign Mapping
                _buildHouseSignMapping(isDark),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _buildBirthDetailsSummary(bool isDark) {
    final bd = widget.birthDetails;

    return SectionCard(
      title: 'Birth Details',
      icon: Icons.person_outline,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: CompactSectionCard(
                  icon: Icons.calendar_today_outlined,
                  label: 'Date',
                  value: DateFormat('d MMM yyyy').format(bd.dateOfBirth),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CompactSectionCard(
                  icon: Icons.access_time_outlined,
                  label: 'Time',
                  value: '${bd.hour.toString().padLeft(2, '0')}:${bd.minute.toString().padLeft(2, '0')}',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          CompactSectionCard(
            icon: Icons.location_on_outlined,
            label: 'Location',
            value: '${bd.latitude.toStringAsFixed(4)}°N, ${bd.longitude.toStringAsFixed(4)}°E',
          ),
        ],
      ),
    );
  }

  Widget _buildChartSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
              ),
              child: const Icon(
                Icons.auto_awesome,
                size: 20,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'North Indian Birth Chart',
              style: AppTextStyles.titleMedium.copyWith(
                color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Chart with animated container
        AnimatedChartContainer(
          child: AspectRatio(
            aspectRatio: 1,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: KundaliChart(kundaliData: _kundaliData!),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAscendantInfo(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withOpacity(0.1),
            AppColors.primaryLight.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: AppColors.goldGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                KundaliData.getSignAbbr(_kundaliData!.ascendantSign),
                style: AppTextStyles.titleLarge.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ascendant (Lagna)',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  KundaliData.getSignName(_kundaliData!.ascendantSign),
                  style: AppTextStyles.headlineSmall.copyWith(
                    color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                  ),
                ),
                Text(
                  '${_kundaliData!.ascendantDegree.toStringAsFixed(2)}° in House 1',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanetaryPositions(bool isDark) {
    return SectionCard(
      title: 'Planetary Positions',
      subtitle: 'Tap to expand details',
      icon: Icons.language,
      child: PlanetGrid(planets: _kundaliData!.planets),
    );
  }

  Widget _buildHouseSignMapping(bool isDark) {
    return SectionCard(
      title: 'House Mapping',
      subtitle: 'Zodiac signs in each house',
      icon: Icons.grid_view_rounded,
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          childAspectRatio: 1.2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: 12,
        itemBuilder: (context, index) {
          final house = index + 1;
          final sign = _kundaliData!.houseToSign[house] ?? house;
          final isLagna = house == 1;

          return Container(
            decoration: BoxDecoration(
              color: isLagna
                  ? AppColors.primary.withOpacity(0.15)
                  : (isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant),
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
              border: Border.all(
                color: isLagna
                    ? AppColors.primary.withOpacity(0.4)
                    : (isDark ? AppColors.darkBorder : AppColors.borderLight),
                width: isLagna ? 1.5 : 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'H$house',
                  style: AppTextStyles.caption.copyWith(
                    color: isLagna
                        ? AppColors.primary
                        : (isDark ? AppColors.darkTextSecondary : AppColors.textSecondary),
                    fontWeight: isLagna ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  KundaliData.getSignAbbr(sign),
                  style: AppTextStyles.labelLarge.copyWith(
                    color: isLagna
                        ? AppColors.primary
                        : (isDark ? AppColors.darkTextPrimary : AppColors.textPrimary),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
