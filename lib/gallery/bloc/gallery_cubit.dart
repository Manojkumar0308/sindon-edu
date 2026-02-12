import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'gallery_service.dart';
import 'gallery_states.dart';


class GalleryCubit  extends Cubit<GalleryStates>{
  GalleryCubit():super(GalleryInitialState());

  Future<void> getGallery({required BuildContext context})async{
    try{
      emit(GalleryLoadingState());
      final response = await GalleryService.fetchGallery(context: context);
      if(response!=null && response.status==true){
        emit(GallerySuccessState(response));

      }
    }catch(e){
      emit(GalleryErrorState(e.toString()));
    }
  }
}