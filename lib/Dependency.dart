import 'package:get/get.dart';
import 'package:login_page/login_screenControlar.dart';

import 'login_screenControlar_2.dart';
class Dependancy extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies

    Get.lazyPut(   ()=>  LoginscreeControlar(),fenix: true);
    Get.lazyPut(   ()=>  LoginscreenControlar2(),fenix: true);



  }
  }