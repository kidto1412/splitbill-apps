import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:split_bill_app/features/receipt_scan/scanner_controller.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final ScannerController controller = Get.put(ScannerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Receipt')),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.capturedImage.value != null) {
                return Image.file(controller.capturedImage.value!);
              }
              return const Center(child: Text('No image captured'));
            }),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  onPressed: () => controller.pickImage(ImageSource.gallery),
                  child: const Icon(Icons.photo_library),
                ),
                FloatingActionButton(
                  onPressed: () => controller.pickImage(ImageSource.camera),
                  child: const Icon(Icons.camera_alt),
                ),
                Obx(
                  () =>
                      controller.isProcessing.value
                          ? const CircularProgressIndicator()
                          : FloatingActionButton(
                            onPressed: controller.processImage,
                            child: const Icon(Icons.check),
                          ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
