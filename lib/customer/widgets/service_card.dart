import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:sanad_showcase/customer/theme/app_colors.dart';
import 'package:sanad_showcase/customer/constants/app_constants.dart';
import 'package:sanad_showcase/customer/widgets/rating_stars.dart';

/// A service card widget for use in grids and horizontal lists.
///
/// Displays: image placeholder, service name, rating, price in ₪,
/// optional discount badge, and optional provider name.
class ServiceCard extends StatelessWidget {
  /// Service display name (Arabic).
  final String name;

  /// Optional network image URL. Falls back to a placeholder icon.
  final String? imageUrl;

  /// Star rating (0.0 – 5.0).
  final double rating;

  /// Number of reviews / ratings.
  final int reviewCount;

  /// Price in shekels.
  final double price;

  /// Original price before discount (shown crossed-out when provided).
  final double? originalPrice;

  /// Discount percentage badge label, e.g. "20%".
  final String? discountLabel;

  /// Name of the provider.
  final String? providerName;

  /// Called when the card is tapped.
  final VoidCallback? onTap;

  const ServiceCard({
    super.key,
    required this.name,
    this.imageUrl,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.price = 0.0,
    this.originalPrice,
    this.discountLabel,
    this.providerName,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppConstants.cardRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Image / Placeholder ──────────────────────────
            _ImageSection(
              imageUrl: imageUrl,
              discountLabel: discountLabel,
            ),

            // ── Content ──────────────────────────────────────
            Padding(
              padding: EdgeInsets.all(10.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  SizedBox(height: 4.h),

                  // Rating
                  Row(
                    children: [
                      RatingStarsDisplay(
                        rating: rating,
                        size: 14,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '($reviewCount)',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 6.h),

                  // Price row
                  Row(
                    children: [
                      Text(
                        '${price.toStringAsFixed(0)} ${AppConstants.currencySymbol}',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                      if (originalPrice != null) ...[
                        SizedBox(width: 6.w),
                        Text(
                          '${originalPrice!.toStringAsFixed(0)} ${AppConstants.currencySymbol}',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textHint,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ],
                  ),

                  // Provider name
                  if (providerName != null) ...[
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.person_outline_rounded,
                          size: 14,
                          color: AppColors.textSecondary,
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            providerName!,
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Image section with discount badge ────────────────────────────────────────

class _ImageSection extends StatelessWidget {
  final String? imageUrl;
  final String? discountLabel;

  const _ImageSection({this.imageUrl, this.discountLabel});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Image or placeholder
        AspectRatio(
          aspectRatio: 16 / 10,
          child: imageUrl != null && imageUrl!.isNotEmpty
              ? Image.network(
                  imageUrl!,
                  fit: BoxFit.cover,
                  headers: const {'ngrok-skip-browser-warning': 'true'},
                  errorBuilder: (_, __, ___) => _placeholder(),
                )
              : _placeholder(),
        ),

        // Discount badge
        if (discountLabel != null)
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppColors.error,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Text(
                discountLabel!,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _placeholder() {
    return Container(
      color: AppColors.background,
      child: Center(
        child: Icon(
          Icons.cleaning_services_rounded,
          size: 40,
          color: AppColors.primaryLight,
        ),
      ),
    );
  }
}
