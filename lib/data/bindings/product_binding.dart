import 'package:get/get.dart';
import 'package:thriftly/data/ViewModel/product_VM.dart';
import 'package:thriftly/data/repositories/product_repository.dart';
import 'package:thriftly/data/repositories/media_repo.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MediaRepo>(() => MediaRepo());
    Get.lazyPut<ProductRepository>(() => ProductRepository());
    Get.lazyPut<ProductViewModel>(() => ProductViewModel());
  }
}