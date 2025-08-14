import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/image_generate_provider.dart';

class ImageDisplayArea extends StatelessWidget {
  const ImageDisplayArea({super.key});

  @override
  Widget build(BuildContext context) {
    final imageProvider = context.watch<ImageGeneratorProvider>();
    
    return Container(
      height: 500,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.grey,
          width: 1,
        ),
      ),
      child: Center(
        child: _buildContent(imageProvider.state, imageProvider.imageData),
      )
    );
  }
  
  Widget _buildContent(ImageState state, Uint8List? imageData){
    switch(state){
      case ImageState.loading:
        return const CircularProgressIndicator();
      case ImageState.success:
        return ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.memory(
            imageData!,
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
        );
      case ImageState.error:
        return const Icon(Icons.error, size: 50, color: Colors.red);
      case ImageState.initial:
      default:
        return const Icon(Icons.image_outlined, size: 60, color: Colors.grey);
    }
  }
}
