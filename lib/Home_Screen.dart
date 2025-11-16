import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:login_page/Fast_page.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<IconData> _icons = [
    Icons.home_outlined,
    Icons.receipt_long_outlined,
    Icons.description_outlined,
    Icons.person_outline,
  ];

  final List<String> _labels = ['Home', 'Report 1', 'Report 2', 'Profile'];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
   final GlobalKey<ScaffoldState>_Scaffoldkey =new GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _Scaffoldkey,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: (){
            _Scaffoldkey.currentState?.openDrawer();
          },
          child: Icon(Icons.menu)
        ),
          title: Text("HOME"), backgroundColor: Colors.green),
      drawer: Container(
        height:double.maxFinite ,
        width: 300,
        color: Colors.green,

      ),

     // backgroundColor: Colors.white,
      body:
          // Column(
          //
          //    mainAxisAlignment: MainAxisAlignment.center,
          //
          //   children: [
          //     ElevatedButton(onPressed: (){
          //       Get.to(MyHomePage(title: '',));
          //     }, child: Text("data"))
          //   ],
          //
          // ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (h) => MyHomePage(title: 'h')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    // button color
                    foregroundColor: Colors.white,
                    // text/icon color
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    shadowColor: Colors.black26,
                  ),

                  child: const Text(
                    'NEXT',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                Text(
                  'Selected: ${_labels[_selectedIndex]}',
                  style: const TextStyle(fontSize: 22),
                ),
              ],
            ),

            //N ElevatedButton(onPressed: (){
            //
            //
            //               Navigator.of(context).push(MaterialPageRoute(builder: (context)=>()
            //               )
            //               );
          ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.green, //black12
              blurRadius: 6,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(_icons.length, (index) {
            final isSelected = _selectedIndex == index;

            return GestureDetector(
              onTap: () => _onItemTapped(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.green : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      _icons[index],
                      color: isSelected ? Colors.white : Colors.grey,
                      size: 24,
                    ),
                    if (isSelected) ...[
                      const SizedBox(width: 8),
                      Text(
                        _labels[index],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
