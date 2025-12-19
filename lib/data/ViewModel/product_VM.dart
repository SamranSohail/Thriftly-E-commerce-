import 'dart:io';
import 'dart:typed_data';

import 'package:get/get.dart';
import '../repositories/product_repository.dart';
import '../repositories/media_repo.dart';
import '../../models/product.dart';

class ProductViewModel extends GetxController {
  final ProductRepository _repo = Get.find<ProductRepository>();
  final MediaRepo _mediaRepo = Get.find<MediaRepo>();

  final RxBool isLoading = false.obs;

  Future<void> addProduct(Product product) async {
    await _repo.addProduct(product);
  }

  Future<void> updateProduct(Product product) async {
    await _repo.updateProduct(product);
  }

  Future<void> deleteProduct(String productId) async {
    await _repo.deleteProduct(productId);
  }

  Stream<List<Product>> productsByCategory(String category) {
    return _repo.getProductsByCategory(category);
  }

  Future<String> uploadImage(File image) async {
    final url = await _mediaRepo.uploadFileByPath(image.path);
    if (url == null) {
      throw Exception("Failed to upload image to Cloudinary");
    }
    return url;
  }

  Future<String> uploadImageBytes(Uint8List bytes) async {
    final url = await _mediaRepo.uploadFileByBytes(bytes);
    if (url == null) {
      throw Exception("Failed to upload image to Cloudinary");
    }
    return url;
  }

  Stream<List<Product>> getAllProducts() {
    return _repo.getProducts();
  }
}