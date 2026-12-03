import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class ProviderBookingRateRow extends StatelessWidget {
  const ProviderBookingRateRow({
    super.key,
    required this.hourlyRate,
  });

  final String hourlyRate;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Booking Hours',
          style: context.tt.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 14.spMin,
            color: UColors.textDark,
          ),
        ),
        Text(
          hourlyRate,
          style: context.tt.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 14.spMin,
            color: const Color(0xFF0E2372),
          ),
        ),
      ],
    );
  }
}
