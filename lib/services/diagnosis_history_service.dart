import 'dart:io';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

class DiagnosisHistoryService {
  static Future<void> saveDiagnosis({
    required File image,
    required String disease,
    required double confidence,
  }) async {
    final directory = await getApplicationDocumentsDirectory();

    final imageDirectory = Directory(
      '${directory.path}/diagnosis_images',
    );

    if (!await imageDirectory.exists()) {
      await imageDirectory.create(recursive: true);
    }

    final extension = image.path.split('.').last;

    final savedImage = await image.copy(
      '${imageDirectory.path}/${DateTime.now().microsecondsSinceEpoch}.$extension',
    );

    final box = await Hive.openBox('diagnoses');

    await box.add({
      'disease': disease,
      'confidence': confidence,
      'imagePath': savedImage.path,
      'date': DateTime.now().toIso8601String(),
    });
  }
}