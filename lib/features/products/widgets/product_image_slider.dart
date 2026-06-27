import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../../core/widgets/custom_network_image.dart';

class ProductImageSlider extends StatelessWidget {
  final List<String> images;

  const ProductImageSlider({
    super.key,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: images.length,
      itemBuilder: (context, index, realIndex) {
        return Padding(
          padding: const EdgeInsets.all(12),
          child: CustomNetworkImage(
            imageUrl: images[index],
            borderRadius: BorderRadius.circular(20),
          ),
        );
      },
      options: CarouselOptions(
        height: 320,
        viewportFraction: 1,
        enlargeCenterPage: true,
        autoPlay: true,
      ),
    );
  }
}