import 'package:flutter/material.dart';
import 'package:image_gen_app/widget/image_display_area.dart';
import 'dart:typed_data';
import 'package:provider/provider.dart';
import '../provider/image_generate_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _promptController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ImageGeneratorProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Image Generator"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
            padding : const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const ImageDisplayArea(),
                const SizedBox(height: 20),

                TextField(
                  controller: _promptController,
                  decoration: const InputDecoration(
                    labelText: 'Enter your brilliant idea...',
                    hintText: 'e.g., a corgi programming in Rust',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Consumer<ImageGeneratorProvider>(
                  builder: (context, value, child) {
                    return ElevatedButton.icon(
                        onPressed: value.state == ImageState.loading ? null : () {
                          FocusScope.of(context).unfocus();
                          provider.generateImage(_promptController.text);
                        },
                        icon: const Icon(Icons.image),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        label: const Text("Generate Image"),
                    );
                  },
                ),

                const SizedBox(height: 16),

                Consumer<ImageGeneratorProvider>(
                  builder: (context, value, child) {
                    if(value.state == ImageState.error){
                      return Text(
                        value.errorMessage,
                        style: const TextStyle(color: Colors.red),
                      );
                    }else{
                      return const SizedBox.shrink();
                    }
                  },
                )
              ],
            ),
        ),
      ),
    );
  }
}
