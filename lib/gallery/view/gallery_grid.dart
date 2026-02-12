import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:shimmer/shimmer.dart';

import '../../utils/router/router_name/router_name.dart';
import '../../widgets/animation_menu.dart';
import '../../widgets/customText.dart';
import 'gallery.dart';

class GalleryGridView extends StatelessWidget {
  final GalleryFolder folder;
  const GalleryGridView({super.key, required this.folder});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: CustomText(
          text: folder.title,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: InkWell(
              onTap: () {
                context.push(RoutesName.notifications);
              },
              child: Icon(LucideIcons.bell),
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: FadeIn(
          child: GridView.builder(
            padding: const EdgeInsets.all(4),
            itemCount: folder.images.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
            ),
            itemBuilder: (_, index) {
              final image = folder.images[index];
              return GestureDetector(
                onTap: () {
                  context.push(
                    RoutesName.imagepreView,
                    extra: {
                      'images': folder.images, // List<String>
                      'index': index,
                    },
                  );
                },
                child: CachedNetworkImage(
                  imageUrl: image,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Container(
                      color: Colors.white,
                    ),
                  ),
                  errorWidget: (context, url, error) => Icon(
                    Icons.broken_image,
                    size: 40,
                    color: Colors.grey.shade300,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
