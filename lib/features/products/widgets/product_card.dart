import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/custom_network_image.dart';
import '../models/product_model.dart';


class ProductCard extends StatelessWidget {

  final ProductModel product;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;
  final bool isFavorite;


  const ProductCard({

    super.key,

    required this.product,

    this.onTap,

    this.onFavorite,

    this.isFavorite = false,

  });



  @override
  Widget build(BuildContext context) {

    final textTheme =
        Theme.of(context).textTheme;



    return Card(

      clipBehavior:
          Clip.antiAlias,


      child: InkWell(

        borderRadius:
            BorderRadius.circular(16),


        onTap:
            onTap,


        child: Column(

          mainAxisSize:
              MainAxisSize.min,


          crossAxisAlignment:
              CrossAxisAlignment.start,


          children: [



            AspectRatio(

              aspectRatio:
                  1.25,


              child: Stack(

                children: [


                  Positioned.fill(

                    child:
                        CustomNetworkImage(

                      imageUrl:
                          product.thumbnail,

                    ),

                  ),




                  if(product.discountPercentage > 0)

                    Positioned(

                      left:
                          8,

                      top:
                          8,


                      child: Container(

                        padding:
                            const EdgeInsets.symmetric(

                          horizontal:
                              8,

                          vertical:
                              4,

                        ),


                        decoration:
                            BoxDecoration(

                          color:
                              AppColors.error,

                          borderRadius:
                              BorderRadius.circular(8),

                        ),


                        child: Text(

                          "-${product.discountPercentage.toStringAsFixed(0)}%",


                          style:
                              textTheme.labelSmall?.copyWith(

                            color:
                                AppColors.white,

                            fontWeight:
                                FontWeight.bold,

                          ),

                        ),

                      ),

                    ),




                  Positioned(

                    right:
                        8,

                    top:
                        8,


                    child: CircleAvatar(

                      radius:
                          18,


                      backgroundColor:
                          AppColors.white,


                      child: IconButton(

                        padding:
                            EdgeInsets.zero,


                        iconSize:
                            18,


                        onPressed:
                            onFavorite,


                        icon: Icon(

                          isFavorite

                              ? Icons.favorite

                              : Icons.favorite_border,


                          color:
                              AppColors.error,

                        ),

                      ),

                    ),

                  ),



                ],

              ),

            ),




            Padding(

              padding:
                  const EdgeInsets.all(10),


              child: Column(

                mainAxisSize:
                    MainAxisSize.min,


                crossAxisAlignment:
                    CrossAxisAlignment.start,


                children: [



                  Text(

                    product.title,


                    maxLines:
                        1,


                    overflow:
                        TextOverflow.ellipsis,


                    style:
                        textTheme.titleMedium,

                  ),




                  const SizedBox(
                    height: 4,
                  ),




                  Text(

                    product.category,


                    maxLines:
                        1,


                    overflow:
                        TextOverflow.ellipsis,


                    style:
                        textTheme.bodySmall?.copyWith(

                      color:
                          AppColors.textSecondary,

                    ),

                  ),




                  const SizedBox(
                    height: 6,
                  ),




                  Row(

                    children: [


                      const Icon(

                        Icons.star,

                        color:
                            AppColors.warning,

                        size:
                            16,

                      ),



                      const SizedBox(
                        width: 4,
                      ),



                      Text(

                        Formatters.rating(
                          product.rating,
                        ),

                        style:
                            textTheme.bodyMedium,

                      ),




                      const Spacer(),




                      if(!product.inStock)

                        Text(

                          "Out of Stock",


                          style:
                              textTheme.labelSmall?.copyWith(

                            color:
                                AppColors.error,

                            fontWeight:
                                FontWeight.bold,

                          ),

                        ),


                    ],

                  ),




                  const SizedBox(
                    height: 8,
                  ),




                  Text(

                    Formatters.currency(
                      product.discountedPrice,
                    ),


                    style:
                        textTheme.titleMedium?.copyWith(

                      color:
                          AppColors.primary,

                      fontWeight:
                          FontWeight.bold,

                    ),

                  ),




                  Text(

                    Formatters.currency(
                      product.price,
                    ),


                    style:
                        textTheme.bodySmall?.copyWith(

                      color:
                          AppColors.textSecondary,

                      decoration:
                          TextDecoration.lineThrough,

                    ),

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