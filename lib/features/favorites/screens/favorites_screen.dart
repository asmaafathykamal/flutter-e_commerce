import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../products/widgets/product_card.dart';
import '../providers/favorites_provider.dart';


class FavoritesScreen extends StatelessWidget {

  const FavoritesScreen({
    super.key,
  });


  @override
  Widget build(BuildContext context) {


    return Scaffold(


      appBar: AppBar(

        title: const Text(
          "Favorites",
        ),

        centerTitle: true,

      ),



      body: Consumer<FavoritesProvider>(


        builder: (
          context,
          favorites,
          child,
        ) {


          if(favorites.favorites.isEmpty){


            return const Center(

              child: Text(
                "No Favorite Products",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

            );


          }



          return GridView.builder(


            padding:
                const EdgeInsets.all(16),


            itemCount:
                favorites.favorites.length,



            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(


              crossAxisCount:
                  2,


              mainAxisSpacing:
                  16,


              crossAxisSpacing:
                  16,


              childAspectRatio:
                  0.65,


            ),



            itemBuilder:
                (context, index) {


              final product =
                  favorites.favorites[index];



              return ProductCard(

                product:
                    product,


                isFavorite:
                    true,


                onFavorite: () {

                  favorites.toggleFavorite(
                    product,
                  );

                },

              );


            },


          );


        },


      ),


    );

  }

}