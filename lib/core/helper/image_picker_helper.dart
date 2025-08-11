import 'package:image_picker/image_picker.dart';

class ImagePickerHelper {
  static Future<XFile?> getImageFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
        source: ImageSource.gallery, maxHeight: 100, maxWidth: 100);
    return image;
  }
}
