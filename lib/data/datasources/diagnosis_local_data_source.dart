import 'dart:io';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../../domain/entities/diagnosis.dart';

class DiagnosisLocalDataSource {
  Future<Box> _getBox() async {
    return Hive.openBox('diagnoses');
  }

  Future<int> saveDiagnosis(Diagnosis diagnosis) async {
    final directory = await getApplicationDocumentsDirectory();

    final imageDirectory = Directory(
      '${directory.path}/diagnosis_images',
    );

    if (!await imageDirectory.exists()) {
      await imageDirectory.create(recursive: true);
    }

    final extension = diagnosis.imagePath.split('.').last;

    final savedImage = await File(diagnosis.imagePath).copy(
      '${imageDirectory.path}/${DateTime.now().microsecondsSinceEpoch}.$extension',
    );

    final box = await _getBox();

    return box.add({
      'disease': diagnosis.disease,
      'confidence': diagnosis.confidence,
      'imagePath': savedImage.path,
      'date': diagnosis.date.toIso8601String(),
    });
  }

  Future<List<Map<String, dynamic>>> getDiagnoses() async {
    final box = await _getBox();

    return box.keys.toList().reversed.map((key) {
      final item = Map<String, dynamic>.from(box.get(key) as Map);

      return {
        ...item,
        'id': key,
      };
    }).toList();
  }

  Future<void> deleteDiagnosis(int id) async {
    final box = await _getBox();

    final item = box.get(id);

    if (item != null) {
      final diagnosis = Map<String, dynamic>.from(item as Map);
      final imageFile = File(diagnosis['imagePath'] as String);

      if (await imageFile.exists()) {
        await imageFile.delete();
      }
    }

    await box.delete(id);
  }

  Future<void> deleteAllDiagnoses() async {
    final box = await _getBox();

    for (final item in box.values) {
      final diagnosis = Map<String, dynamic>.from(item as Map);
      final imageFile = File(diagnosis['imagePath'] as String);

      if (await imageFile.exists()) {
        await imageFile.delete();
      }
    }

    await box.clear();
  }
}