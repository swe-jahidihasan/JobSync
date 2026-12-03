import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class SignInIllustration extends StatelessWidget {
  const SignInIllustration({
    super.key,
    this.assetPath,
    this.height,
  });

  final String? assetPath;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final double illustrationHeight = height ?? 190.h;

    if (assetPath != null) {
      return Center(
        child: Image.asset(
          assetPath!,
          height: illustrationHeight,
          fit: BoxFit.contain,
        ),
      );
    }

    return Center(
      child: SizedBox(
        width: 240.w,
        height: illustrationHeight,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _IllustrationLeavesAndGroundPainter(),
              ),
            ),
            Positioned(
              left: 24.w,
              top: 42.h,
              child: const _UserAvatarBadge(),
            ),
            Positioned(
              right: 16.w,
              bottom: 18.h,
              child: const _UserAvatarBadge(),
            ),
            Positioned(
              left: 56.w,
              top: 16.h,
              bottom: 12.h,
              child: const _TabletMockupCard(),
            ),
            Positioned(
              right: 22.w,
              top: 6.h,
              child: const _ThinkGeniusCloud(),
            ),
            Positioned(
              right: 32.w,
              bottom: 10.h,
              child: SizedBox(
                width: 64.w,
                height: 128.h,
                child: CustomPaint(
                  painter: _PersonSilhouettePainter(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabletMockupCard extends StatelessWidget {
  const _TabletMockupCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112.w,
      padding: EdgeInsets.all(USizes.sm.w),
      decoration: BoxDecoration(
        color: UColors.textDark,
        borderRadius: BorderRadius.circular(USizes.borderRadiusMd.r),
        boxShadow: [
          BoxShadow(
            color: UColors.black.withValues(alpha: 0.08),
            blurRadius: USizes.sm.r,
            offset: Offset(0, USizes.xs.h),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          color: UColors.primary,
          borderRadius: BorderRadius.circular(USizes.borderRadiusSm.r),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: USizes.sm.w,
          vertical: USizes.md.h,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 24.w,
              height: 24.w,
              decoration: const BoxDecoration(
                color: UColors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person,
                size: USizes.iconSm.spMin,
                color: UColors.textDark,
              ),
            ),
            USizes.sm.verticalSpace,
            Container(
              width: double.infinity,
              height: 10.h,
              decoration: BoxDecoration(
                color: UColors.white,
                borderRadius: BorderRadius.circular(USizes.borderRadiusSm.r),
              ),
            ),
            USizes.xs.verticalSpace,
            Container(
              width: double.infinity,
              height: 10.h,
              decoration: BoxDecoration(
                color: UColors.white,
                borderRadius: BorderRadius.circular(USizes.borderRadiusSm.r),
              ),
            ),
            USizes.sm.verticalSpace,
            Container(
              width: 34.w,
              height: 10.h,
              decoration: BoxDecoration(
                color: UColors.textDark,
                borderRadius: BorderRadius.circular(USizes.borderRadiusSm.r),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UserAvatarBadge extends StatelessWidget {
  const _UserAvatarBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22.w,
      height: 22.w,
      decoration: BoxDecoration(
        color: UColors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: UColors.grey,
          width: 1,
        ),
      ),
      child: Icon(
        Icons.person_outline,
        size: USizes.iconXs.spMin,
        color: UColors.darkGrey,
      ),
    );
  }
}

class _ThinkGeniusCloud extends StatelessWidget {
  const _ThinkGeniusCloud();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: USizes.sm.w,
        vertical: USizes.xs.h,
      ),
      decoration: BoxDecoration(
        color: UColors.navBorderLight,
        borderRadius: BorderRadius.circular(USizes.cardRadiusLg.r),
      ),
      child: Text(
        'Think\nGenius',
        textAlign: TextAlign.center,
        style: context.tt.labelLarge?.copyWith(
          fontSize: 9.spMin,
          fontWeight: FontWeight.w600,
          height: 1.15,
          color: UColors.textDark,
        ),
      ),
    );
  }
}

class _IllustrationLeavesAndGroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final groundPaint = Paint()
      ..color = UColors.grey
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(size.width * 0.14, size.height - 10),
      Offset(size.width * 0.88, size.height - 10),
      groundPaint,
    );

    final leafPaint = Paint()
      ..color = UColors.darkGrey.withValues(alpha: 0.45)
      ..style = PaintingStyle.fill;

    final stemPaint = Paint()
      ..color = UColors.darkGrey.withValues(alpha: 0.45)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    _drawBranch(
      canvas,
      Offset(size.width * 0.24, size.height - 10),
      Offset(size.width * 0.14, size.height * 0.50),
      stemPaint,
      leafPaint,
      5,
    );

    _drawBranch(
      canvas,
      Offset(size.width * 0.46, size.height * 0.12),
      Offset(size.width * 0.52, size.height * 0.01),
      stemPaint,
      leafPaint,
      4,
    );

    _drawBranch(
      canvas,
      Offset(size.width * 0.72, size.height - 10),
      Offset(size.width * 0.86, size.height * 0.55),
      stemPaint,
      leafPaint,
      5,
    );
  }

  void _drawBranch(
    Canvas canvas,
    Offset start,
    Offset end,
    Paint stemPaint,
    Paint leafPaint,
    int leafCount,
  ) {
    canvas.drawLine(start, end, stemPaint);

    final angle = math.atan2(end.dy - start.dy, end.dx - start.dx);
    for (int i = 1; i <= leafCount; i++) {
      final t = i / (leafCount + 0.5);
      final cx = start.dx + (end.dx - start.dx) * t;
      final cy = start.dy + (end.dy - start.dy) * t;

      for (final side in [-1.0, 1.0]) {
        canvas.save();
        canvas.translate(cx, cy);
        canvas.rotate(angle + side * 0.65);
        canvas.drawOval(
          const Rect.fromLTWH(0, -3, 8, 4.5),
          leafPaint,
        );
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PersonSilhouettePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final darkPaint = Paint()..color = UColors.textDark;
    final primaryPaint = Paint()..color = UColors.primary;
    final jacketPaint = Paint()..color = UColors.grey;
    final skinPaint = Paint()..color = UColors.white;

    // Legs / Trousers
    final leftLeg = Path()
      ..moveTo(w * 0.42, h * 0.55)
      ..lineTo(w * 0.56, h * 0.55)
      ..lineTo(w * 0.62, h * 0.94)
      ..lineTo(w * 0.50, h * 0.94)
      ..close();
    canvas.drawPath(leftLeg, primaryPaint);

    final rightLeg = Path()
      ..moveTo(w * 0.54, h * 0.55)
      ..lineTo(w * 0.68, h * 0.55)
      ..lineTo(w * 0.72, h * 0.94)
      ..lineTo(w * 0.60, h * 0.94)
      ..close();
    canvas.drawPath(rightLeg, primaryPaint);

    // Shoes
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.44, h * 0.94, w * 0.16, h * 0.05),
        const Radius.circular(3),
      ),
      skinPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.56, h * 0.94, w * 0.18, h * 0.05),
        const Radius.circular(3),
      ),
      skinPaint,
    );

    // Torso / Coat
    final torso = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.38, h * 0.24, w * 0.34, h * 0.33),
      const Radius.circular(10),
    );
    canvas.drawRRect(torso, jacketPaint);

    // Arm holding small device
    final arm = Path()
      ..moveTo(w * 0.44, h * 0.28)
      ..lineTo(w * 0.20, h * 0.40)
      ..lineTo(w * 0.26, h * 0.46)
      ..lineTo(w * 0.50, h * 0.36)
      ..close();
    canvas.drawPath(arm, jacketPaint);

    // Small tablet in hand
    canvas.save();
    canvas.translate(w * 0.14, h * 0.34);
    canvas.rotate(-0.35);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, w * 0.16, h * 0.12),
        const Radius.circular(2),
      ),
      darkPaint,
    );
    canvas.restore();

    // Head & Hair
    canvas.drawCircle(Offset(w * 0.50, h * 0.14), w * 0.13, skinPaint);
    final hair = Path()
      ..addArc(
        Rect.fromCircle(center: Offset(w * 0.51, h * 0.13), radius: w * 0.14),
        -2.6,
        3.4,
      );
    canvas.drawPath(hair, darkPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

