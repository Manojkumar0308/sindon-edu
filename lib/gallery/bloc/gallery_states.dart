import 'package:sindon_edu_app/gallery/model/gallery_model.dart';

abstract class GalleryStates{}
class GalleryInitialState extends GalleryStates{}
class GalleryLoadingState extends GalleryStates{}
class GallerySuccessState extends GalleryStates{
  final GalleryResponseModel galleryResponseModel;

  GallerySuccessState(this.galleryResponseModel);
}
class GalleryErrorState extends GalleryStates{
  final String error;

  GalleryErrorState(this.error);
}