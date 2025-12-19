import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:thriftly/data/ViewModel/product_VM.dart';
import 'package:thriftly/models/product.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({Key? key}) : super(key: key);

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  String _category = 'vehicles';
  File? _imageFile; // used on mobile
  Uint8List? _webImage; // used on web for preview & upload
  XFile? _pickedFile;
  Product? _editingProduct;
  String? _existingImageUrl;

  final ProductViewModel _vm = Get.find<ProductViewModel>();
  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // If navigated with an existing product (for edit), prefill fields
    final args = Get.arguments;
    if (args != null && args is Map && args['product'] is Product) {
      _editingProduct = args['product'] as Product;
      _titleController.text = _editingProduct!.title;
      _descController.text = _editingProduct!.description;
      _priceController.text = _editingProduct!.price;
      _category = _editingProduct!.category;
      _existingImageUrl = _editingProduct!.imageUrl;
    }
  }

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked != null) {
      _pickedFile = picked;
      if (kIsWeb) {
        final bytes = await picked.readAsBytes();
        setState(() {
          _webImage = bytes;
          _imageFile = null;
        });
      } else {
        setState(() {
          _imageFile = File(picked.path);
          _webImage = null;
        });
      }
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    // If creating new product, require image. If editing, image is optional (keep existing imageUrl)
    if (_editingProduct == null) {
      if (!kIsWeb && _imageFile == null) {
        Get.snackbar('Image required', 'Please pick an image');
        return;
      }
      if (kIsWeb && _webImage == null) {
        Get.snackbar('Image required', 'Please pick an image');
        return;
      }
    }

    try {
      _vm.isLoading.value = true;
      String imageUrl = _existingImageUrl ?? '';
      // If user picked a new image, upload it and overwrite imageUrl
      if (kIsWeb && _webImage != null) {
        imageUrl = await _vm.uploadImageBytes(_webImage!);
      } else if (!kIsWeb && _imageFile != null) {
        imageUrl = await _vm.uploadImage(_imageFile!);
      }

      final product = Product(
        id: _editingProduct?.id,
        title: _titleController.text.trim(),
        description: _descController.text.trim(),
        price: _priceController.text.trim(),
        category: _category,
        imageUrl: imageUrl,
      );

      if (_editingProduct != null && _editingProduct!.id != null) {
        await _vm.updateProduct(product);
      } else {
        await _vm.addProduct(product);
      }
      Get.back();
      Get.snackbar('Success', 'Product saved');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      _vm.isLoading.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_editingProduct != null ? 'Edit Product' : 'Add Product')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Title', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _titleController,
                validator: (v) => v == null || v.isEmpty ? 'Enter title' : null,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              Text('Description', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _descController,
                validator: (v) => v == null || v.isEmpty ? 'Enter description' : null,
                maxLines: 3,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              Text('Price', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _priceController,
                validator: (v) => v == null || v.isEmpty ? 'Enter price' : null,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              Text('Category', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _category,
                items: const [
                  DropdownMenuItem(value: 'vehicles', child: Text('Vehicles')),
                  DropdownMenuItem(value: 'mobiles', child: Text('Mobiles')),
                  DropdownMenuItem(value: 'electronics', child: Text('Electronics')),
                  DropdownMenuItem(value: 'bikes', child: Text('Bikes')),
                  DropdownMenuItem(value: 'property', child: Text('Property')),
                  DropdownMenuItem(value: 'furniture', child: Text('Furniture')),
                  DropdownMenuItem(value: 'clothes', child: Text('Clothes')),
                ],
                onChanged: (v) => setState(() => _category = v ?? 'vehicles'),
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              Text('Image', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: kIsWeb
                      ? (_webImage == null
                          ? (_existingImageUrl == null || _existingImageUrl!.isEmpty
                              ? Center(child: Text('Tap to pick image', style: GoogleFonts.poppins()))
                              : ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(_existingImageUrl!, fit: BoxFit.cover)))
                          : ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.memory(_webImage!, fit: BoxFit.cover)))
                      : (_imageFile == null
                          ? (_existingImageUrl == null || _existingImageUrl!.isEmpty
                              ? Center(child: Text('Tap to pick image', style: GoogleFonts.poppins()))
                              : ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(_existingImageUrl!, fit: BoxFit.cover)))
                          : ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.file(_imageFile!, fit: BoxFit.cover))),
                ),
              ),
              const SizedBox(height: 18),
              Obx(() => SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _vm.isLoading.value ? null : _submit,
                      child: _vm.isLoading.value
                          ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                          : const Text('Save Product'),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
