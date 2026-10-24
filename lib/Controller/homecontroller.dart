import 'package:get/get.dart';

class HomeController extends GetxController {
  bool openPitSelected = true;
  bool hotelSelected = false;

  switchToOpenPit() {
    openPitSelected = true;
    hotelSelected = false;
    update();
  }

  switchToHotel() {
    openPitSelected = false;
    hotelSelected = true;
    update();
  }
}
