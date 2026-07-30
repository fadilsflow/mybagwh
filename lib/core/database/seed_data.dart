import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mybagwh/core/utils/logger.dart';

/// Checks whether the remote catalog is available.
///
/// Catalog writes are intentionally not performed by the client because
/// Firestore rules only allow administrators to manage products.
abstract final class SeedData {
  static Future<void> seedIfEmpty() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('products')
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) {
      AppLogger.info(
        'Katalog Firestore masih kosong; aplikasi memakai katalog tas bawaan.',
      );
    }
  }
}
