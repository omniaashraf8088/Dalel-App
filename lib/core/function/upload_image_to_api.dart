import 'package:image_picker/image_picker.dart';
import 'package:dalel_app/core/api/end_pionts.dart';
import 'package:dio/dio.dart';

Future<dynamic> upLoadImageToApi(XFile image) async {
  final dio = Dio();
  final formData = FormData.fromMap({
    'image': await MultipartFile.fromFile(image.path, 
    filename: image.path.split('/').last),
  });

  final response = await dio.post(
    EndPionts.profilePic,
    data: formData,
    options: Options(headers: {'Content-Type': 'multipart/form-data'}),
  );
  return response.data;
}
