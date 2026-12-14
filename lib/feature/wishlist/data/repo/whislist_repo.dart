import 'dart:developer';

import 'package:bookia/core/services/dio/api_endpoints.dart';
import 'package:bookia/core/services/dio/dio_provider.dart';
import 'package:bookia/core/services/local/local_helper.dart';
import 'package:bookia/feature/wishlist/data/models/wish_list_response/datum.dart';
import 'package:bookia/feature/wishlist/data/models/wish_list_response/wish_list_response.dart';

class WhislistRepo {
  static Future<WishListResponse?> getWishList() async {
    try {
      var res = await DioProvider.get(
        endpoint: ApiEndpoints.wishList,
        headers: {
          "Authorization":
              "Bearer ${SharedPref.getUserData()?.token ?? "No token found"}",
        },
      );
      
      if (res.statusCode == 200) {
        var data = WishListResponse.fromJson(res.data);
        saveWishListLocally(data.data?.data?? []);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }

  static Future<WishListResponse?> addToWishList({required int productId}) async {
    try {
      var res = await DioProvider.post(
        endpoint: ApiEndpoints.addTowishList,
        data : {"product_id" : productId},
        headers: {
          "Authorization":
              "Bearer ${SharedPref.getUserData()?.token ?? "No token found"}",
        },
      );
      
      if (res.statusCode == 200) {
        var data = WishListResponse.fromJson(res.data);
        saveWishListLocally(data.data?.data?? []);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }

  static Future<WishListResponse?> removeWishList({required int productId}) async {
    try {
      var res = await DioProvider.post(
        endpoint: ApiEndpoints.removeFromWishList,
        data : {"product_id" : productId},
        headers: {
          "Authorization":
              "Bearer ${SharedPref.getUserData()?.token ?? "No token found"}",
        },
      );
      
      if (res.statusCode == 200) {
        var data = WishListResponse.fromJson(res.data);
        saveWishListLocally(data.data?.data?? []);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }

  static saveWishListLocally(List<WishListProduct>wisListIds){
    SharedPref.saveWishList(wisListIds.map((e)=> e.id ?? 0).toList());
  }
}
