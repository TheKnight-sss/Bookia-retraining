import 'package:bookia/feature/wishlist/data/models/wish_list_response/datum.dart';
import 'package:bookia/feature/wishlist/data/repo/whislist_repo.dart';
import 'package:bookia/feature/wishlist/presentation/cubit/wish_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishListCubit extends Cubit<WishListState> {
  WishListCubit() : super(WishListInitial());

  List<WishListProduct> books = [];

  getWishList() async{
    emit(WishListLoading());
    var res = await WhislistRepo.getWishList();

    if(res != null){
      books = res.data?.data ?? [];
      emit(WishListLoaded());
  }else{
      emit(WishListError());
    }
  }

  removeFromWishList({required int productId}) async{
    emit(WishListLoading());
    var res = await WhislistRepo.removeWishList(productId: productId);

    if(res != null){
      books = res.data?.data ?? [];
      emit(WishListLoaded());
  }else{
      emit(WishListError());
    }
  }
  
}