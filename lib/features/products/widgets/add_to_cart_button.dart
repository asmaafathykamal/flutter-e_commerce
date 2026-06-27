import 'package:flutter/material.dart';

class AddToCartButton extends StatelessWidget {

  final VoidCallback? onPressed;


  const AddToCartButton({
    super.key,
    required this.onPressed,
  });


  @override
  Widget build(BuildContext context) {

    return SizedBox(

      width: double.infinity,

      height: 55,


      child: ElevatedButton.icon(

        onPressed: onPressed,


        icon: const Icon(
          Icons.shopping_cart,
        ),


        label: const Text(
          "Add To Cart",
          style: TextStyle(
            fontSize: 18,
          ),
        ),

      ),

    );

  }
}