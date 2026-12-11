import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/datasources/ai_service.dart';
import '../../domain/entities/diagnosis.dart';
import '../../data/datasources/diagnosis_local_data_source.dart';
import '../../data/repositories/diagnosis_repository_impl.dart';
import '../../domain/usecases/diagnosis_usecases.dart';
import 'result_page.dart';

class DiagnosisPage extends StatefulWidget {
  const DiagnosisPage({super.key});

  @override
  State<DiagnosisPage> createState() => _DiagnosisPageState();
}

class _DiagnosisPageState extends State<DiagnosisPage> {
  File? image;

  final AiService _aiService = AiService();
final _repository = DiagnosisRepositoryImpl(
  DiagnosisLocalDataSource(),
);

late final _saveDiagnosis = SaveDiagnosis(_repository);
  bool _isAnalyzing = false;
  bool _modelLoaded = false;

  Future<void> pickImage() async {
    final picker = ImagePicker();

    final pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedImage != null && mounted) {
      setState(() {
        image = File(pickedImage.path);
      });
    }
  }

  Future<void> diagnosePlant() async {
    if (image == null || _isAnalyzing) return;

    setState(() {
      _isAnalyzing = true;
    });

    try {
      if (!_modelLoaded) {
        await _aiService.loadModel();
        _modelLoaded = true;
      }

      final imageBytes = await image!.readAsBytes();

      final result = _aiService.classifyImage(imageBytes);

      await _saveDiagnosis(
  Diagnosis(
    disease: result['label'] as String,
    confidence: (result['confidence'] as num).toDouble(),
    imagePath: image!.path,
    date: DateTime.now(),
  ),
);

      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultPage(
            disease: result['label'] as String,
            confidence: (result['confidence'] as num).toDouble(),
            imageFile: image!,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Diagnosis failed: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _aiService.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF2E7D32);
    const darkGreen = Color(0xFF1B5E20);
    const background = Color(0xFFF7FAF6);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text(
          'Plant Diagnosis',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: background,
        foregroundColor: darkGreen,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Check your plant health',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Upload a clear photo of your plant leaf to identify possible diseases.',
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 24),

            // Image selection area
            Container(
              height: 280,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: const Color(0xFFC8E6C9),
                ),
              ),
              child: image != null
                  ? Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(23),
                          child: Image.file(
                            image!,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.contain,
                          ),
                        ),
                        Positioned(
                          top: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.9),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check_circle,
                              color: green,
                              size: 22,
                            ),
                          ),
                        ),
                      ],
                    )
                  : const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add_photo_alternate_outlined,
                          size: 75,
                          color: green,
                        ),
                        SizedBox(height: 18),
                        Text(
                          'No image selected',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: darkGreen,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Your plant photo will appear here',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
            ),

            const SizedBox(height: 20),

            // Photo tips
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFE5EEE5),
                ),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    color: green,
                    size: 24,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Photo tips',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: darkGreen,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Choose a clear, well-lit photo. Make sure the affected leaf is visible and in focus.',
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.5,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Choose image button
            OutlinedButton.icon(
              onPressed: _isAnalyzing ? null : pickImage,
              icon: const Icon(Icons.photo_library_outlined),
              label: const Text('Choose Plant Image'),
              style: OutlinedButton.styleFrom(
                foregroundColor: green,
                minimumSize: const Size(double.infinity, 56),
                side: const BorderSide(color: green),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            if (image != null) ...[
              const SizedBox(height: 12),

              // Diagnosis button
              ElevatedButton.icon(
                onPressed: _isAnalyzing ? null : diagnosePlant,
                icon: _isAnalyzing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.auto_awesome),
                label: Text(
                  _isAnalyzing
                      ? 'Analyzing your plant...'
                      : 'Diagnose Plant',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: green,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: green.withValues(alpha: 0.7),
                  disabledForegroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 56),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}