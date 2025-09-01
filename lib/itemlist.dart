import 'package:oquindolabact4/items.dart';

class Itemlist {
  List<Items> itemList = [
    Items(
      image: 'assets/images/N64.png',
      title: 'Nintendo 64',
      rate: 4,
      sold: '300',
      location: 'Niigata Prefecture, Japan',
      price: '6,000.00',
      liked: false,
    ),
    Items(
      image: 'assets/images/SwitchOLED.png',
      title: 'Nintendo Switch OLED',
      rate: 4,
      sold: '120000',
      location: 'Tokyo, Japan',
      price: '29,980.00',
      liked: false,
    ),
    Items(
      image: 'assets/images/Gamecube.jpg',
      title: 'Nintendo Gamecube',
      rate: 4,
      sold: '120000',
      location: 'Tokyo, Japan',
      price: '14,000.00',
      liked: false,
    ),
  ];
}
