import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:split_bill_app/core/entities/receipt.dart';

class ScannerController extends GetxController {
  final Rx<File?> capturedImage = Rx<File?>(null);
  final RxBool isProcessing = RxBool(false);
  final RxString ocrText = RxString('');

  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);
    if (image != null) {
      capturedImage.value = File(image.path);
    }
  }

  Future<void> processImage() async {
    if (capturedImage.value == null) return;
    
    isProcessing.value = true;
    try {
      final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
      final inputImage = InputImage.fromFile(capturedImage.value!);
      final RecognizedText recognizedText = await textRecognizer.processImage(inputImage);
      
      ocrText.value = recognizedText.text;
      
      // Parse receipt data
      final receipt = parseReceipt(ocrText.value);
      Get.toNamed('/assign', arguments: receipt);
    } catch (e) {
      Get.snackbar('Error', 'Failed to process image');
    } finally {
      isProcessing.value = false;
    }
  }

  Receipt parseReceipt(String text) {
    // TODO: Implement AI parsing for Indonesian receipts
    final lines = text.split('\n');
    List<ReceiptItem> items = [];
    
    for (final line in lines) {
      if (line.contains(RegExp(r'\d+[,.]\d+'))) {
        final parts = line.split(RegExp(r'\s+'));
        if (parts.length >= 2) {
          items.add(ReceiptItem(
            name: parts[0],
            quantity: 1,
            price: 0,
          ));
        }
      }
    }
    
    return Receipt(
      storeName: 'Unknown Store',
      date: DateTime.now(),
      items: items,
      total: 0,
    );
  }
}