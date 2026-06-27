import 'package:flutter/material.dart';

class CheckoutForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController addressController;

  const CheckoutForm({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.addressController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: nameController,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: "Full Name",
            prefixIcon: Icon(Icons.person),
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return "Please enter your full name";
            }
            return null;
          },
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: phoneController,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: "Phone Number",
            prefixIcon: Icon(Icons.phone),
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return "Please enter your phone number";
            }

            if (value.length != 11) {
              return "Phone number must be 11 digits";
            }

            return null;
          },
        ),

        const SizedBox(height: 16),

        TextFormField(
          controller: addressController,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: "Shipping Address",
            prefixIcon: Icon(Icons.location_on),
            border: OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return "Please enter your shipping address";
            }
            return null;
          },
        ),
      ],
    );
  }
}
