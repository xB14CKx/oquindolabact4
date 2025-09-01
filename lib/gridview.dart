import 'package:flutter/material.dart';
import 'package:oquindolabact4/itemlist.dart';
import 'package:oquindolabact4/items.dart';

class Gridviewsetup extends StatefulWidget {
  const Gridviewsetup({super.key});

  @override
  State<Gridviewsetup> createState() => _GridviewsetupState();
}

class _GridviewsetupState extends State<Gridviewsetup> {
  Itemlist items = Itemlist();

  Widget listCard(Items item) => Card(
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            item.image,
            width: MediaQuery.of(context).size.width,
            height: 190,
          ),
          Text(
            item.title,
            softWrap: false,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 15),
          ),
          Text(
            '¥${item.price}',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          ratingSold(item),
          location(item),
          buttons(item),
        ],
      ),
    ),
  );

  Widget starsYellow(i) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (int x = 0; x < i; x++)
        const Icon(Icons.star, color: Colors.yellow, size: 20),
      for (int y = 0; y < 5 - i; y++)
        const Icon(Icons.star, color: Colors.grey),
    ],
  );

  //Rating Sold

  Widget ratingSold(Items item) => Row(
    children: [
      starsYellow(item.rate),
      const SizedBox(width: 5),
      Text('${item.sold} sold'),
    ],
  );

  //Location Widget
  Widget location(Items item) => Row(
    children: [
      const Icon(Icons.add_location, size: 18),
      Expanded(
        child: Text(
          softWrap: false,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          item.location,
        ),
      ),
    ],
  );

  //Widget for buttonlike
  Widget buttonLike(Items item) => TextButton.icon(
    onPressed: () {},
    icon: const Icon(Icons.thumb_up_sharp, color: Colors.grey),
    label: const Text('Like', style: TextStyle(color: Colors.black26)),
  );

  //Widget for button add to cart
  Widget buttonaddtoCart(Items item) => TextButton.icon(
    onPressed: () {},
    icon: const Icon(Icons.remove_red_eye, color: Colors.grey),
    label: const Text('View', style: TextStyle(color: Colors.black26)),
  );

  //Widget parent button
  Widget buttons(Items item) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [buttonLike(item), buttonaddtoCart(item)],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grid View'),
        centerTitle: true,
        backgroundColor: Colors.grey,
      ),
      body: GridView.builder(
        physics: const BouncingScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 360,
        ),
        itemCount: items.itemList.length,
        itemBuilder: (BuildContext ctx, index) {
          return listCard(items.itemList[index]);
        },
      ),
    );
  }
}
