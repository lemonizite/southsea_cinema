import 'package:southsea_cinema/models/basket_item.dart';

class BasketRepository {
  BasketRepository._internal();
  static final BasketRepository instance = BasketRepository._internal();

  final List<BasketItem> _items = [];

  List<BasketItem> getItems() => List.unmodifiable(_items);

  void addItem(BasketItem item) {
    _items.add(item);
  }

  void removeItem(BasketItem item) {
    _items.remove(item);
  }

  void clear() {
    _items.clear();
  }

  double get total => _items.fold(
      0, (previousValue, element) => previousValue + element.subtotal);
}
