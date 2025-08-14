import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';

import '../services/api_service.dart';

enum ImageState {initial, loading, success, error}

class ImageGeneratorProvider with ChangeNotifier{
  ImageState _state = ImageState.initial;
  Uint8List? _imageData;
  String _errorMessage = '';

  ImageState get state => _state;
  Uint8List? get imageData => _imageData;
  String get errorMessage => _errorMessage;

  Future<void> generateImage(String prompt) async {
      if(prompt.isEmpty){
        _state = ImageState.error;
        _errorMessage = "Please enter a prompt";
        notifyListeners();
        return;
      }

      _state = ImageState.loading;
      _errorMessage = "";
      _imageData = null;
      notifyListeners();

      try {
        final base64Image = await ApiService.generateImage(prompt);
        _state = ImageState.success;
        _imageData = base64Decode(base64Image);

      }catch(error){
        _state = ImageState.error;
        _errorMessage = error.toString();

      }finally{
        notifyListeners();
      }
  }
}