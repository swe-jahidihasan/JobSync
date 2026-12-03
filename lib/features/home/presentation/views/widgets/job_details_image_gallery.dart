import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class JobDetailsImageGallery extends StatelessWidget {
  const JobDetailsImageGallery({
    super.key,
    required this.images,
    required this.selectedIndex,
    required this.onSelectImage,
  });

  final List<String> images;
  final int selectedIndex;
  final ValueChanged<int> onSelectImage;

  @override
  Widget build(BuildContext context) {
    final activeImage =
        images.isNotEmpty ? images[selectedIndex.clamp(0, images.length - 1)] : null;

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: activeImage != null
              ? Image.asset(
                  activeImage,
                  width: double.infinity,
                  height: 165.h,
                  fit: BoxFit.cover,
                )
              : Container(
                  width: double.infinity,
                  height: 165.h,
                  color: const Color(0xFFE5E7EB),
                ),
        ),
        10.verticalSpace,
        Row(
          children: List.generate(3, (index) {
            final hasImage = index < images.length;
            final isSelected = hasImage && index == selectedIndex;

            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: index < 2 ? 10.w : 0),
                child: GestureDetector(
                  onTap: hasImage ? () => onSelectImage(index) : null,
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5E7EB),
                        borderRadius: BorderRadius.circular(8.r),
                        border: isSelected
                            ? Border.all(
                                color: const Color(0xFF0E2372),
                                width: 1.5,
                              )
                            : null,
                      ),
                      child: hasImage
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(7.r),
                              child: Image.asset(
                                images[index],
                                fit: BoxFit.cover,
                              ),
                            )
                          : null,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
