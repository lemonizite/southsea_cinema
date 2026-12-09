import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';

void main() {
  late BasketRepository repository;

  setUp(() {
    repository = BasketRepository.instance;
    repository.clear();
  });

  test('starts empty', () {
    final List<BasketItem> items = repository.getItems();

    expect(items.isEmpty, true);
    expect(items.length, 0);
  });
  test('adding/removing an item increases/decreases count and total', () {
    final testItem = BasketItem(
      movie: Movie(
        id: "test-movie",
        title: "test movie",
        synopsis: "...",
        ageRating: "1",
        screeningTime: "never",
        posterImagePath: "none",
        ticketPrice: 10.00,
      ),
      quantity: 3,
    );
    repository.addItem(testItem);
    List<BasketItem> items = repository.getItems();

    expect(items.length, 1);
    expect(repository.total, 30.00);

    repository.removeItem(testItem);
    items = repository.getItems();
    expect(items.isEmpty, true);
    expect(items.length, 0);
  });
}
