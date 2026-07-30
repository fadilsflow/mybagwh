import 'package:flutter_test/flutter_test.dart';
import 'package:mybagwh/features/product/data/bag_catalog.dart';

void main() {
  test('MyBagWH built-in catalog contains valid bag products', () {
    final products = BagCatalog.products;
    final ids = products.map((product) => product.id).toSet();

    expect(products, hasLength(8));
    expect(ids, hasLength(products.length));
    expect(
      products.every(
        (product) =>
            product.name.isNotEmpty &&
            product.price > 0 &&
            product.imageUrl?.startsWith('assets/images/mybagwh_') == true,
      ),
      isTrue,
    );
  });
}
