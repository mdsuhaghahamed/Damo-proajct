import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'login_screenControlar.dart';

class WelcomePage extends StatelessWidget {

  String name, email, phone;


  WelcomePage({required this.name, required this.email, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Colors.lightGreenAccent,
        title: Text("IDENFICATION", style: TextStyle(

          fontWeight: FontWeight.w500,
          color: Colors.purpleAccent,
          fontSize: 50,
        ),),
      ),

      body: GetBuilder<LoginscreeControlar>(
          builder: (abc) {
            return Container(

              decoration: BoxDecoration(color: Colors.cyanAccent),


              child: Center(


                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    //Text('Name:  ${name}'),
                    //  Text('Email:  ${email}'),
                    // Text('Phone:  ${phone}'),
                    Text("Thise is valu of A:${abc.a}"),
                    Text("Thise is valu of B:${abc.b}"),

                    ElevatedButton(onPressed: () {
                      abc.totalValue();
                    }, child: Text("sum")),

                    Text("This is a+b sum :${abc.sum}"),

                    ElevatedButton(onPressed: () {
                      abc.totalValue();
                    }, child: Text("sab")),

                    Text("This is B-A sab:${abc.sab}"),
                  ],

                ),
              ),
            );
          }
      ),
    );
  }
}

