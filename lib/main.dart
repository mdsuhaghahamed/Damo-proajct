import 'package:flutter/material.dart';
import 'package:login_page/Dependency.dart';
// import 'package:login_page/Home_Screen.dart';
// import 'package:login_page/login_screen.dart';
import 'package:login_page/splase_screen.dart';

void main() {

  Dependancy ob= Dependancy();

  ob.dependencies();
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // debugShowCheckedModeBanner:false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),debugShowCheckedModeBanner:false,
      home: SplaseScreen(),
    );
  }
}

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});
//
//
//   final String title;
//
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage> {
//
//   TextEditingController _name = new TextEditingController();
//   TextEditingController _email = new TextEditingController();
//   TextEditingController _phone = new TextEditingController();
//  //<<<<<<<<<<<= int _counter = 0;
//
//   // void _incrementCounter() {
//   //   setState(() {
//   //
//   //     _counter++;
//   //   });
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//         appBar: AppBar(
//           backgroundColor:Colors.amber,
//           centerTitle:true ,
//           title: Text("HOME",style: TextStyle(
//             fontWeight: FontWeight.w600,
//             decoration: TextDecoration.underline,
//             color: Colors.blue,
//             fontSize: 50,
//           ),
//           ),),
//      body:Container(
//        width: double.maxFinite,
//
//
//
//
//        decoration: BoxDecoration(
//
//            color: Colors.white60,
//            borderRadius: BorderRadius.circular(20)
//
//        ),
//
//
//      child:Column(
//        mainAxisAlignment: MainAxisAlignment.center,
//        children: [
//
//          Padding(
//            padding: const EdgeInsets.all(8.0),
//            child: TextField(
//              controller: _name,
//              decoration: InputDecoration(
//                border:OutlineInputBorder() ,
//                labelText: 'Enter your name'
//              ),
//
//
//            ),
//          ),
//          Padding(
//            padding: const EdgeInsets.all(8.0),
//            child: TextField(
//              controller: _email,
//              decoration: InputDecoration(
//                  border:OutlineInputBorder() ,
//                  labelText: 'Enter your email'
//              ),
//
//
//            ),
//          ),
//          Padding(
//            padding: const EdgeInsets.all(8.0),
//            child: TextField(
//              controller: _phone,
//              decoration: InputDecoration(
//                  border:OutlineInputBorder() ,
//                  labelText: 'Enter your phone'
//              ),
//
//
//            ),
//          ),
//          SizedBox(height: 20,),
//          ElevatedButton(onPressed: (){
//
//
//            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>WelcomePage(name: _name.text, email: _email.text, phone: _phone.text)
//            )
//            );
//
//          }, child: Text('Go to Welcomr page'))
//        ],
//      ),
//      ),
//       // appBar: AppBar(
//       //
//       //   backgroundColor: Theme.of(context).colorScheme.inversePrimary,
//       //
//       //   title: Text(widget.title),
//       // ),
//       // body: Center(
//       //
//       //   child: Column(
//       //
//       //     mainAxisAlignment: MainAxisAlignment.center,
//       //     children: <Widget>[
//       //       const Text('You have pushed the button this many times:'),
//       //       Text(
//       //         '$_counter',
//       //         style: Theme.of(context).textTheme.headlineMedium,
//       //       ),
//       //     ],
//       //   ),
//       // ),
//       // floatingActionButton: FloatingActionButton(
//       //   onPressed: _incrementCounter,
//       //   tooltip: 'Increment',
//       //   child: const Icon(Icons.add),
//       // ),
//     );
//   }
// }
