import 'package:flutter/material.dart';
import 'package:sanad_showcase/customer/theme/app_colors.dart';

/// Read-only star rating display widget.
///
/// Supports full and half stars, custom size, and color.
///
/// ```dart
/// RatingStarsDisplay(rating: 4.5)
/// RatingStarsDisplay(rating: 3.0, size: 20, color: Colors.amber)
/// ```
class RatingStarsDisplay extends StatelessWidget {
  /// Rating value from 0.0 to 5.0.
  final double rating;

  /// Total number of stars (default: 5).
  final int starCount;

  /// Size of each star icon.
  final double size;

  /// Filled star color.
  final Color? color;

  /// Empty star color.
  final Color? emptyColor;

  /// Spacing between stars.
  final double spacing;

  const RatingStarsDisplay({
    super.key,
    required this.rating,
    this.starCount = 5,
    this.size = 18,
    this.color,
    this.emptyColor,
    this.spacing = 2,
  });

  @override
  Widget build(BuildContext context) {
    final Color filledColor = color ?? AppColors.starFilled;
    final Color unfilledColor = emptyColor ?? AppColors.starEmpty;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(starCount, (index) {
        final double starValue = index + 1;

        IconData icon;
        Color iconColor;

        if (rating >= starValue) {
          // Full star
          icon = Icons.star_rounded;
          iconColor = filledColor;
        } else if (rating >= starValue - 0.5) {
          // Half star
          icon = Icons.star_half_rounded;
          iconColor = filledColor;
        } else {
          // Empty star
          icon = Icons.star_border_rounded;
          iconColor = unfilledColor;
        }

        return Padding(
          padding: EdgeInsetsDirectional.only(
            end: index < starCount - 1 ? spacing : 0,
          ),
          child: Icon(icon, size: size, color: iconColor),
        );
      }),
    );
  }
}

/// Interactive star rating widget that lets users select a rating by tapping.
///
/// ```dart
/// InteractiveRatingStars(
///   rating: 0,
///   onRatingChanged: (value) => setState(() => _rating = value),
/// )
/// ```
class InteractiveRatingStars extends StatelessWidget {
  /// Current rating value.
  final double rating;

  /// Callback when the rating changes.
  final ValueChanged<double> onRatingChanged;

  /// Total number of stars.
  final int starCount;

  /// Size of each star icon.
  final double size;

  /// Filled star color.
  final Color? color;

  /// Empty star color.
  final Color? emptyColor;

  /// Whether to allow half-star selection.
  final bool allowHalf;

  /// Spacing between stars.
  final double spacing;

  const InteractiveRatingStars({
    super.key,
    required this.rating,
    required this.onRatingChanged,
    this.starCount = 5,
    this.size = 36,
    this.color,
    this.emptyColor,
    this.allowHalf = false,
    this.spacing = 6,
  });

  @override
  Widget build(BuildContext context) {
    final Color filledColor = color ?? AppColors.starFilled;
    final Color unfilledColor = emptyColor ?? AppColors.starEmpty;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(starCount, (index) {
        final double starValue = index + 1;

        IconData icon;
        Color iconColor;

        if (rating >= starValue) {
          icon = Icons.star_rounded;
          iconColor = filledColor;
        } else if (allowHalf && rating >= starValue - 0.5) {
          icon = Icons.star_half_rounded;
          iconColor = filledColor;
        } else {
          icon = Icons.star_border_rounded;
          iconColor = unfilledColor;
        }

        return GestureDetector(
          onTap: () {
            if (allowHalf) {
              // Tap on a full star toggles between half and full
              if (rating == starValue) {
                onRatingChanged(starValue - 0.5);
              } else {
                onRatingChanged(starValue);
              }
            } else {
              onRatingChanged(starValue);
            }
          },
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              end: index < starCount - 1 ? spacing : 0,
            ),
            child: Icon(icon, size: size, color: iconColor),
          ),
        );
      }),
    );
  }
}
