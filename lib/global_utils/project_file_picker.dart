import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class ProjectPickerFile {
  Future<Map<String, dynamic>?> uploadFile(ImageSource source) async {
    try {
      var camera = ImagePicker();

      File? _image;

      final pickedFile = await camera.pickImage(source: source);

      if (pickedFile != null && pickedFile.path != 'null') {
        _image = File(pickedFile.path);
        String type = '.' + _image.path.split('.').last;
        List<int> bytes = _image.readAsBytesSync();
        String base = base64Encode(bytes);
        log(base, name: 'base');
        Map<String, dynamic> body = {
          'format': '.' + _image.path.split('.').last,
          'base': base
        };
        log(_image.path, name: 'splitTest');
        log(body.toString(), name: 'Test');
        return body;
      }
    } catch (err) {
      log(err.toString(), name: 'err');
      return null;
    }

    return null;
  }
}
