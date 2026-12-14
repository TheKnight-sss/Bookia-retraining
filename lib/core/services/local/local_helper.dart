import 'dart:convert';

import 'package:bookia/feature/auth/data/models/auth_response/data.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static late SharedPreferences pref;

  static const String kuserData = "userData";
  static const String kwishList = "wishList";

  static init() async {
    pref = await SharedPreferences.getInstance();
  }

  static saveUserData(UserModel? model) {
    if (model == null) return;
    //to parse object to map use (toJson)
    var json = model.toJson();
    //to parse map to String use (jsonEncode) from dart : convert

    var jsonToString = jsonEncode(json);
    saveData(kuserData, jsonToString);
  }

  static UserModel? getUserData() {
    String? stringData = getData(kuserData);
    if (stringData == null) return null;

    var stringToJson = jsonDecode(stringData);
    return UserModel.fromJson(stringToJson);
  }

  static saveData(String key, dynamic value) {
    if (value is int) {
      pref.setInt(key, value);
    } else if (value is String) {
      pref.setString(key, value);
    } else if (value is bool) {
      pref.setBool(key, value);
    } else if (value is double) {
      pref.setDouble(key, value);
    } else if (value is List<String>) {
      pref.setStringList(key, value);
    }
  }

  static saveWishList(List<int> wishListIds) {
    List<String> listOfString = wishListIds.map((id) => id.toString()).toList();
    saveData(kwishList, listOfString);
  }

  static List<int>? getWishList(){
    List<String>? wishList = getData(kwishList);
    if (wishList == null) return null;
    List<int> listOfInt = wishList.map((id) => int.parse(id)).toList();
    return listOfInt;
  }

  static dynamic getData(String key) {
    return pref.get(key);
  }

  static remove(String key) async {
    await pref.remove(key);
  }
}
