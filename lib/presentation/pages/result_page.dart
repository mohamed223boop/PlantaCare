import 'dart:io';

import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String disease;
  final double confidence;
  final File imageFile;

  const ResultPage({
    super.key,
    required this.disease,
    required this.confidence,
    required this.imageFile,
  });

  String _formatName(String value) {
    return value
        .replaceAll(',_', ' ')
        .replaceAll('_', ' ')
        .replaceAll('(', '')
        .replaceAll(')', '')
        .split(' ')
        .map((word) {
          if (word.isEmpty) return word;
          return word[0].toUpperCase() + word.substring(1);
        })
        .join(' ');
  }

  Map<String, String> _getDiagnosis() {
    final parts = disease.split('___');

    if (parts.length != 2) {
      return {
        'plant': 'Unknown',
        'condition': _formatName(disease),
      };
    }

    return {
      'plant': _formatName(parts[0]),
      'condition': _formatName(parts[1]),
    };
  }

  List<String> _getTips() {
    final value = disease.toLowerCase();

    if (value.endsWith('___healthy')) {
      return [
        'Continue watering your plant according to its needs.',
        'Avoid overwatering and make sure the soil drains well.',
        'Inspect leaves regularly for early signs of disease.',
        'Provide suitable sunlight and good air circulation.',
      ];
    }

    if (value.contains('spider_mites')) {
      return [
        'Check the undersides of leaves for mites and webbing.',
        'Separate the affected plant from other plants if possible.',
        'Keep the plant clean and remove severely damaged leaves.',
        'Use a suitable mite-control product according to its label.',
      ];
    }

    if (value.contains('yellow_leaf_curl') ||
        value.contains('mosaic_virus')) {
      return [
        'Separate affected plants from healthy plants.',
        'Inspect the plant for insects that may spread viruses.',
        'Disinfect gardening tools after handling affected plants.',
        'Seek local agricultural advice about managing the infection.',
      ];
    }

    if (value.contains('huanglongbing') ||
        value.contains('haunglongbing') ||
        value.contains('citrus_greening')) {
      return [
        'Seek confirmation from a local agricultural specialist.',
        'Inspect citrus trees for signs of the disease and its insect vector.',
        'Do not move potentially infected plant material to other areas.',
        'Follow local agricultural guidance for disease management.',
      ];
    }

    if (value.contains('bacterial')) {
      return [
        'Remove severely affected leaves when appropriate.',
        'Avoid watering directly onto leaves.',
        'Disinfect pruning tools after working on affected plants.',
        'Avoid moving infected plant material between plants.',
      ];
    }

    return [
      'Remove severely affected leaves and dispose of them safely.',
      'Avoid watering directly onto the leaves.',
      'Improve air circulation around the plant.',
      'Avoid handling plants when their leaves are wet.',
      'Use a suitable disease-control product according to its label.',
    ];
  }

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF2E7D32);
    const darkGreen = Color(0xFF1B5E20);
    const background = Color(0xFFF7FAF6);

    final diagnosis = _getDiagnosis();
    final isHealthy =
        diagnosis['condition']!.toLowerCase() == 'healthy';
    final tips = _getTips();
    final progress = confidence.clamp(0.0, 1.0).toDouble();

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text(
          'Diagnosis Result',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: background,
        foregroundColor: darkGreen,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Plant image
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Image.file(
                imageFile,
                width: double.infinity,
                height: 230,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 24),

            // Result heading
            Icon(
              isHealthy
                  ? Icons.check_circle_rounded
                  : Icons.eco_rounded,
              size: 65,
              color: green,
            ),

            const SizedBox(height: 12),

            Text(
              isHealthy ? 'Healthy Plant!' : 'Disease Detected',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              isHealthy
                  ? 'Your plant appears healthy according to the model.'
                  : 'The AI model identified a possible plant disease.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 24),

            // Diagnosis information
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: const Color(0xFFC8E6C9),
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.local_florist_outlined,
                    size: 38,
                    color: green,
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Plant',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    diagnosis['plant']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),

                  const SizedBox(height: 22),

                  const Divider(color: Color(0xFFC8E6C9)),

                  const SizedBox(height: 18),

                  Text(
                    isHealthy ? 'Plant Condition' : 'Detected Disease',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    diagnosis['condition']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Confidence
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Model Confidence',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                      Text(
                        '${(confidence * 100).toStringAsFixed(2)}%',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: darkGreen,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      backgroundColor: Colors.white,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        green,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Care recommendations
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: const Color(0xFFE0E8DF),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.lightbulb_outline,
                        color: green,
                        size: 26,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Care Recommendations',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: darkGreen,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  ...tips.map(
                    (tip) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.check_circle_outline,
                            color: green,
                            size: 21,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              tip,
                              style: const TextStyle(
                                fontSize: 14,
                                height: 1.5,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Disclaimer
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Color(0xFF9A7200),
                    size: 22,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'This result is an AI prediction, not a confirmed diagnosis. '
                      'Recommendations are general guidance and may not replace '
                      'professional agricultural advice.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            // Back to home
            ElevatedButton.icon(
              onPressed: () {
                Navigator.popUntil(
                  context,
                  (route) => route.isFirst,
                );
              },
              icon: const Icon(Icons.home_outlined),
              label: const Text(
                'Back to Home',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}