import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../model/recipe_model/recipe_model.dart';

class StorageService {

  Future<bool> isFirstLaunch() async{
    final prefs =await SharedPreferences.getInstance();
    return prefs.getBool("first")??true;
  }

  Future<void> setFirstDone() async{
    final prefs=await SharedPreferences.getInstance();
    await prefs.setBool("first", false);
  }


  Future<void> setFavDish(List<RecipeModel> favList) async{
    final prefs=await SharedPreferences.getInstance();
    await prefs.setStringList(
      'FavList',
      favList.map((r) => jsonEncode(r.toJson())).toList(),
    );
  }

  Future<List<RecipeModel>> getFavDish() async{
    final prefs=await SharedPreferences.getInstance();
    return (prefs.getStringList('FavList') ?? [])
        .map((s) => RecipeModel.fromJson(jsonDecode(s)))
        .toList();
  }

  Future<bool> isLoggedIn()  async{
    final prefs=await SharedPreferences.getInstance();
    return prefs.getBool("login")?? false;
  }

  Future<void> setSkipped()  async{
    final prefs=await SharedPreferences.getInstance();
    prefs.setBool("skipped",true);
  }

  Future<bool> isSkipped()  async{
    final prefs=await SharedPreferences.getInstance();
    return prefs.getBool("skipped")?? false;
  }

  Future<void> login()  async{
    final prefs=await SharedPreferences.getInstance();
    prefs.setBool("login",true);
    prefs.setBool("first",false);
  }

  Future<void> logOut()  async{
    final prefs=await SharedPreferences.getInstance();
    prefs.setBool("login",false);
  }
}