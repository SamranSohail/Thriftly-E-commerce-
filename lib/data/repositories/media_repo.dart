import "dart:typed_data";
import "package:cloudinary_sdk/cloudinary_sdk.dart";
class MediaRepo{
  late Cloudinary cloudinary;
  MediaRepo(){
    cloudinary = Cloudinary.full(
      apiKey:'574718631766596',
      apiSecret:'M1EVsli4SY9ZRbkqsItGSlqksUs',
      cloudName:'dzeir2wlf',
    );
  }
  Future<String?> uploadFileByPath(String path) async {
    final response = await cloudinary.uploadResource(
        CloudinaryUploadResource(
          filePath: path,
          resourceType: CloudinaryResourceType.image,
        )
    );
    if(response.isSuccessful) return response.url;
    print(response.error);
    return null;
  }

  Future<String?> uploadFileByBytes(Uint8List path) async {
    final response = await cloudinary.uploadResource(
        CloudinaryUploadResource(
          fileBytes: path,
          resourceType: CloudinaryResourceType.image,
        )
    );
    if(response.isSuccessful) return response.url;
    print(response.error);
    return null;
  }
}