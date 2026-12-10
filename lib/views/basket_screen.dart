import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';

class BasketScreen extends StatefulWidget {
  const BasketScreen({super.key});

  @override
  State<BasketScreen> createState() => _BasketScreenState();
}

class _BasketScreenState extends State<BasketScreen> {
  void _removeItem(BasketItem item) {
    setState(() {
      BasketRepository.instance.removeItem(item);
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = BasketRepository.instance.getItems();

    final Widget bodyContent;
    if (items.isEmpty) {
      bodyContent = const Text("Basket is empty");
    } else {
      bodyContent = Expanded(
        child: ListView.builder(
          itemBuilder: (context, index) {
            final BasketItem item = items[index];
            return ListTile(
              title: Text(item.movie.title),
              subtitle: Text(item.formattedSubtotal),
              isThreeLine: true,
              trailing: IconButton(
                  onPressed: () => _removeItem(item),
                  icon: const Icon(Icons.delete)),
              tileColor: cinemaFontWhite,
            );
          },
          itemCount: items.length,
        ),
      );
    }

    return Scaffold(
        appBar: AppBar(title: const Text('Basket')),
        drawer: const NavDrawer(),
        body: Column(
          children: [
            bodyContent,
            Text(
                "Total: £${BasketRepository.instance.total.toStringAsFixed(2)}"),
          ],
        ));
  }
}
