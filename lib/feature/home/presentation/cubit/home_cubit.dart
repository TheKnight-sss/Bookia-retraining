import 'package:bookia/core/services/local/local_helper.dart';
import 'package:bookia/feature/home/data/models/best_seller_response/best_seller_response.dart';
import 'package:bookia/feature/home/data/models/best_seller_response/product.dart';
import 'package:bookia/feature/home/data/models/sliders_response/slider.dart';
import 'package:bookia/feature/home/data/models/sliders_response/sliders_response.dart';
import 'package:bookia/feature/home/data/repo/home_repo.dart';
import 'package:bookia/feature/home/presentation/cubit/home_state.dart';
import 'package:bookia/feature/wishlist/data/repo/whislist_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitialState());

  List<Product> products = [];
  List<SliderModel> sliders = [];

  getInitData() async {
    emit(HomeLoadingState());

    var slider = HomeRepo.getSliders();
    var bestSeller = HomeRepo.getBestSeller();

    var result = await Future.wait([slider, bestSeller]);

    var sliderRes = result[0] as SlidersResponse?;
    var bestSellerRes = result[1] as BestSellerResponse?;

    if (sliderRes != null || bestSellerRes != null) {
      products = bestSellerRes?.data?.products ?? [];
      sliders = sliderRes?.data?.sliders ?? [];
      emit(HomeSuccessState());
    } else {
      emit(HomeErrorState());
    }
  }

  addRemoveWishList({required int productId}) async {
    emit(HomeLoadingState());
    if (checkIfWishList(productId)) {
      var res = await WhislistRepo.removeWishList(productId: productId);
      if (res != null) {
        emit(HomeSuccessState(message: "Removed From WishList"));
      } else {
        emit(HomeErrorState());
      }
    } else {
      var res = await WhislistRepo.addToWishList(productId: productId);
      if (res != null) {
        emit(HomeSuccessState(message: "Added To WishList"));
      } else {
        emit(HomeErrorState());
      }
    }
  }

  bool checkIfWishList(int productId) {
    var cashedWishList = SharedPref.getWishList();

    return cashedWishList?.contains(productId) ?? false;
  }
}
