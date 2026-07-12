import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ImageCarousel extends StatelessWidget {
  final List<String> images;

  const ImageCarousel({
    super.key,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: images.length,

      options: CarouselOptions(
        height: 320,
        viewportFraction: 1,
        enlargeCenterPage: false,
        enableInfiniteScroll: images.length > 1,
      ),

      itemBuilder: (context, index, realIndex) {
        return GestureDetector(
          onTap: () {
            context.push(
              "/image-preview",
              extra: {
                "images": images,
                "index": index,
              },
            );
          },

          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),

            child: CachedNetworkImage(
              imageUrl: images[index],
              width: double.infinity,
              fit: BoxFit.cover,

              placeholder: (context, url) =>
              const Center(
                child: CircularProgressIndicator(),
              ),

              errorWidget: (context, url, error) =>
              const Icon(Icons.error),
            ),
          ),
        );
      },
    );
  }
}