import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mybagwh/shared/widgets/adaptive_image.dart';

void main() {
  testWidgets('local catalog image uses AssetImage on every platform', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AdaptiveImage(source: 'assets/images/mybagwh_tote.png'),
      ),
    );

    final image = tester.widget<Image>(find.byType(Image));
    expect(image.image, isA<AssetImage>());
  });

  testWidgets('invalid image source renders its fallback', (tester) async {
    const fallbackKey = Key('fallback');
    await tester.pumpWidget(
      const MaterialApp(
        home: AdaptiveImage(
          source: '',
          fallback: SizedBox(key: fallbackKey),
        ),
      ),
    );

    expect(find.byKey(fallbackKey), findsOneWidget);
  });
}
