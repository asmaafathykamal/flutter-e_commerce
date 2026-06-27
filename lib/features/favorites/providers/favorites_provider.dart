import 'package:flutter/material.dart';

import '../../products/models/product_model.dart';


class FavoritesProvider extends ChangeNotifier {

  final List<ProductModel> _favorites = [];


  List<ProductModel> get favorites => _favorites;



  bool isFavorite(int productId) {

    return _favorites.any(
      (product) => product.id == productId,
    );

  }



  void toggleFavorite(ProductModel product) {


    if(isFavorite(product.id)){


      _favorites.removeWhere(
        (item) => item.id == product.id,
      );


    }else{


      _favorites.add(product);


    }


    notifyListeners();

  }



  void clearFavorites(){

    _favorites.clear();

    notifyListeners();

  }


}