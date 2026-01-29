import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';

/// A premium styled button with gradient background, loading state, and animations.
class PremiumButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final IconData? icon;
  final IconData? trailingIcon;
  final double? width;
  final double height;
  final bool useGradient;

  const PremiumButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.icon,
    this.trailingIcon,
    this.width,
    this.height = 56,
    this.useGradient = true,
  });

  @override
  State<PremiumButton> createState() => _PremiumButtonState();
}

class _PremiumButtonState extends State<PremiumButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    if (widget.onPressed != null && !widget.isLoading) {
      setState(() => _isPressed = true);
      _animationController.forward();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    _animationController.reverse();
    setState(() => _isPressed = false);
  }

  void _handleTapCancel() {
    _animationController.reverse();
    setState(() => _isPressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null || widget.isLoading;

    if (widget.isOutlined) {
      return _buildOutlinedButton(isDisabled);
    }

    return _buildFilledButton(isDisabled);
  }

  Widget _buildFilledButton(bool isDisabled) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: child,
        );
      },
      child: GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        onTapCancel: _handleTapCancel,
        onTap: widget.isLoading ? null : widget.onPressed,
        child: AnimatedContainer(
          duration: AppTheme.animationFast,
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            gradient: isDisabled
                ? null
                : (widget.useGradient ? AppColors.goldGradient : null),
            color: isDisabled
                ? AppColors.border
                : (widget.useGradient ? null : AppColors.primary),
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
            boxShadow: isDisabled || _isPressed
                ? null
                : [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: Material(
            color: Colors.transparent,
            child: Center(
              child: widget.isLoading
                  ? _buildLoadingIndicator()
                  : _buildButtonContent(isDisabled),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOutlinedButton(bool isDisabled) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: child,
        );
      },
      child: GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        onTapCancel: _handleTapCancel,
        onTap: widget.isLoading ? null : widget.onPressed,
        child: AnimatedContainer(
          duration: AppTheme.animationFast,
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: _isPressed
                ? AppColors.primary.withOpacity(0.05)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
            border: Border.all(
              color: isDisabled ? AppColors.border : AppColors.primary,
              width: 1.5,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: Center(
              child: widget.isLoading
                  ? _buildLoadingIndicator(outlined: true)
                  : _buildButtonContent(isDisabled, outlined: true),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingIndicator({bool outlined = false}) {
    return SizedBox(
      width: 24,
      height: 24,
      child: CircularProgressIndicator(
        strokeWidth: 2.5,
        valueColor: AlwaysStoppedAnimation<Color>(
          outlined ? AppColors.primary : AppColors.textOnPrimary,
        ),
      ),
    );
  }

  Widget _buildButtonContent(bool isDisabled, {bool outlined = false}) {
    final textColor = outlined
        ? (isDisabled ? AppColors.textTertiary : AppColors.primary)
        : (isDisabled ? AppColors.textTertiary : AppColors.textOnPrimary);

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.icon != null) ...[
          Icon(widget.icon, size: 20, color: textColor),
          const SizedBox(width: 10),
        ],
        Text(
          widget.text,
          style: AppTextStyles.buttonLarge.copyWith(color: textColor),
        ),
        if (widget.trailingIcon != null) ...[
          const SizedBox(width: 10),
          Icon(widget.trailingIcon, size: 20, color: textColor),
        ],
      ],
    );
  }
}

/// A smaller variant of the premium button for secondary actions.
class PremiumButtonSmall extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;

  const PremiumButtonSmall({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        child: isLoading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.textOnPrimary),
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 16),
                    const SizedBox(width: 6),
                  ],
                  Text(text, style: AppTextStyles.buttonSmall),
                ],
              ),
      ),
    );
  }
}
