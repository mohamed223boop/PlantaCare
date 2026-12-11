import 'dart:convert';


import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

class AiService {
  Interpreter? _interpreter;
  List<String> _labels = [];

  Future<void> loadModel() async {
    _interpreter = await Interpreter.fromAsset(
      'assets/plantacare_model.tflite',
    );

    final labelsJson = await rootBundle.loadString(
      'assets/plantacare_labels.json',
    );

    _labels = List<String>.from(jsonDecode(labelsJson));
  }

  Map<String, dynamic> classifyImage(Uint8List imageBytes) {
    if (_interpreter == null) {
      throw Exception('AI model is not loaded.');
    }

    final decodedImage = img.decodeImage(imageBytes);

    if (decodedImage == null) {
      throw Exception('Could not decode image.');
    }

    final resizedImage = img.copyResize(
      decodedImage,
      width: 224,
      height: 224,
    );

    final input = [
      List.generate(224, (y) {
        return List.generate(224, (x) {
          final pixel = resizedImage.getPixel(x, y);

          return [
            (pixel.r.toDouble() / 127.5) - 1.0,
            (pixel.g.toDouble() / 127.5) - 1.0,
            (pixel.b.toDouble() / 127.5) - 1.0,
          ];
        });
      }),
    ];

    final output = [
      List<double>.filled(_labels.length, 0.0),
    ];

    _interpreter!.run(input, output);

    final probabilities = output[0];

    int bestIndex = 0;

    for (int i = 1; i < probabilities.length; i++) {
      if (probabilities[i] > probabilities[bestIndex]) {
        bestIndex = i;
      }
    }

    return {
      'label': _labels[bestIndex],
      'confidence': probabilities[bestIndex],
    };
  }

  void close() {
    _interpreter?.close();
    _interpreter = null;
  }
}