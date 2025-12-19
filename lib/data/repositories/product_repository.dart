import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/product.dart';

class ProductRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collectionName = 'products';

  Future<void> addProduct(Product product) async {
    final map = product.toMap();
    map['createdAt'] = FieldValue.serverTimestamp();
    await _firestore.collection(collectionName).add(map);
  }

  Stream<List<Product>> getProducts() {
    return _firestore
        .collection(collectionName)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => Product.fromMap(doc.data(), doc.id))
        .toList());
  }

  Stream<List<Product>> getProductsByCategory(String category) {
    return _firestore
        .collection(collectionName)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Product.fromMap(doc.data(), doc.id))
            .where((p) => p.category == category)
            .toList());
  }

  // Update Product
  Future<void> updateProduct(Product product) async {
    if (product.id != null) {
      await _firestore
          .collection(collectionName)
          .doc(product.id)
          .update(product.toMap());
    }
  }

  // Delete Product
  Future<void> deleteProduct(String productId) async {
    await _firestore.collection(collectionName).doc(productId).delete();
  }
}
