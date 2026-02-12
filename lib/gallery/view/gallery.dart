import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/utils/colors.dart';
import 'package:sindon_edu_app/widgets/animation_menu.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../utils/router/router_name/router_name.dart';
import '../../widgets/customText.dart';
import '../../widgets/empty_widget.dart';
import '../bloc/gallery_cubit.dart';
import '../bloc/gallery_states.dart';
import 'package:shimmer/shimmer.dart';
class GalleryView extends StatelessWidget {
 const GalleryView({super.key});


  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const CustomText(
          text: 'Gallery',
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
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<GalleryCubit>().getGallery(context: context);
        },
        child: BlocBuilder<GalleryCubit, GalleryStates>(
          builder: (context, state) {
            if (state is GalleryLoadingState) {
              return Padding(
                padding: const EdgeInsets.all(15.0),
                child: Skeletonizer(
                  enabled: true,enableSwitchAnimation: true,
                  child: GridView.builder(
                    shrinkWrap: true,
                    itemCount: 10,
                    itemBuilder: (context, index) {


                      return Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: Colors.white,
                          ),
                        ),
                      );
                    },
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 5,
                      mainAxisSpacing: 5,
                    ),
                  ),
                ),
              );
            }
        
            if (state is GallerySuccessState) {
              final galleries = state.galleryResponseModel.data?.galleries ?? [];
        
              if (galleries.isEmpty) {
                return EmptyWidget(size: size, student: null, text: 'No gallery data found', image: 'assets/images/no_data.png',onTap: (){
                  context.read<GalleryCubit>().getGallery(context: context);
                },);
              }
        
              return Padding(
                padding: const EdgeInsets.all(15.0),
                child: GridView.builder(
                  shrinkWrap: true,
                  itemCount: galleries.length,
                  itemBuilder: (context, index) {
                    final gallery = galleries[index];
        
                    return GalleryCard(
                      folder: GalleryFolder(
                        title: gallery.title ?? 'N/A',
                        images: gallery.images ?? [],
                      ),
                    );
                  },
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 5,
                  ),
                ),
              );
            }
        
            return const SizedBox();
          },
        ),
      ),
    );
  }
}



class GalleryFolder {
  final String title;
  final List<String> images;

  GalleryFolder({required this.title, required this.images});
}

class GalleryCard extends StatelessWidget {
  const GalleryCard({super.key, required this.folder, this.fullWidth = false});
  final GalleryFolder folder;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {

        context.push(
          RoutesName.galleryGridView,
          extra: {'title': folder.title, 'images': folder.images},
        );
      },
      child: Container(
        height: fullWidth ? 220 : 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// IMAGE
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(14),
                ),
                child: Image.network(
                  folder.images.first,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),


            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: folder.title,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  CustomText(
                    text: '${folder.images.length}',
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
