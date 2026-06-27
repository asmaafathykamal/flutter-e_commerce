import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../app/routes.dart';
import '../../auth/providers/auth_provider.dart';


class SplashScreen extends StatefulWidget {

  const SplashScreen({super.key});


  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();

}



class _SplashScreenState extends State<SplashScreen> {


  @override
  void initState() {

    super.initState();

    Future.delayed(
      const Duration(seconds: 2),
      () {

        final auth =
            context.read<AuthProvider>();


        if(auth.isLoggedIn){

          Navigator.pushReplacementNamed(
            context,
            Routes.home,
          );


        }else{

          Navigator.pushReplacementNamed(
            context,
            Routes.login,
          );

        }

      },
    );

  }




  @override
  Widget build(BuildContext context) {

    return const Scaffold(

      body: Center(

        child: CircularProgressIndicator(),

      ),

    );

  }

}