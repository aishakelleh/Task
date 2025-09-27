import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/dependecy_injection.dart';
import '../cubit/date_time/date_time_cubit.dart';
import '../cubit/task/task_cubit.dart';
import 'homepage.dart';

class Intro extends StatelessWidget {
  const Intro({super.key});
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white,
                Colors.lightBlueAccent.withOpacity(0.1),
                Colors.greenAccent.withOpacity(0.1),
                Colors.yellow.withOpacity(0.1),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 147,
                left: 131,
                child: Image.asset('assets/image/female.png', width: 159, height: 184),
              ),
              Positioned(
                top: 136,
                left: 276,
                child: Image.asset('assets/image/blue.png', width: 31.348432682945095, height: 26.59867108000124),
              ),
              Positioned(
                top: 279,
                left: 79,
                child: Image.asset('assets/image/vais.png', width: 36, height: 52),
              ),
              Positioned(
                top: 180,
                left: 84,
                child: Image.asset('assets/image/chart.png', width: 26, height: 26),
              ),
              Positioned(
                top: 310,
                left: 67,
                child: Image.asset('assets/image/close.png', width: 26, height: 22),
              ),
              Positioned(
                top: 225,
                left: 245,
                child: Image.asset('assets/image/multy.png', width: 62, height: 42),
              ),
              Positioned(
                top: 69,
                left: 104,
                child: Image.asset('assets/image/clock.png', width: 40, height: 50),
              ),
              Positioned(
                bottom: 100,
                left: 0,
                right: 0,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                const Text(
                      "Task Management &\nTo-Do List",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                const SizedBox(height: 16),
                    Text(
                      "This productive tool is designed to help\n you better manage your task\n project-wise conveniently!",
                      style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                      textAlign: TextAlign.center,
                    ),
                 const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_)=>Homepage()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:const Color(0xff5F33E1),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding:const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                      ),
                      child:const  Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(width: 80,),
                          Text("Let's Start",style: TextStyle(color: Colors.white),),
                          SizedBox(width: 80,),
                          Icon(Icons.arrow_forward,color: Colors.white,),
                        ],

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

