import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  late Future<List<Map<String, dynamic>>> _historyFuture;

  @override
  void initState() {
    super.initState();
    _historyFuture = _loadHistory();
  }

  Future<List<Map<String, dynamic>>> _loadHistory() async {
    final box = await Hive.openBox('diagnoses');

    return box.keys.toList().reversed.map((key) {
      final item = Map<String, dynamic>.from(box.get(key) as Map);

      return {
        ...item,
        'key': key,
      };
    }).toList();
  }

  String _formatDisease(String value) {
    return value
        .replaceAll('___', ' - ')
        .replaceAll('_', ' ')
        .replaceAll(', ', ' ')
        .split(' ')
        .map((word) {
          if (word.isEmpty) return word;
          return word[0].toUpperCase() + word.substring(1);
        })
        .join(' ');
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }

  Future<void> _deleteDiagnosis(
    Map<String, dynamic> diagnosis,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Diagnosis'),
        content: const Text(
          'Are you sure you want to delete this diagnosis?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final box = await Hive.openBox('diagnoses');

    final imageFile = File(diagnosis['imagePath'] as String);

    try {
      if (await imageFile.exists()) {
        await imageFile.delete();
      }
    } catch (_) {}

    await box.delete(diagnosis['key']);

    if (!mounted) return;

    setState(() {
      _historyFuture = _loadHistory();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Diagnosis deleted successfully.'),
      ),
    );
  }

  Future<void> _deleteAllDiagnoses() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete All History'),
        content: const Text(
          'Are you sure you want to delete all diagnosis records?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Delete All',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final box = await Hive.openBox('diagnoses');

    for (final item in box.values) {
      final diagnosis = Map<String, dynamic>.from(item as Map);
      final imageFile = File(diagnosis['imagePath'] as String);

      try {
        if (await imageFile.exists()) {
          await imageFile.delete();
        }
      } catch (_) {}
    }

    await box.clear();

    if (!mounted) return;

    setState(() {
      _historyFuture = _loadHistory();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All diagnosis history deleted.'),
      ),
    );
  }

  Widget _buildEmptyState() {
    const green = Color(0xFF2E7D32);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(28),
              decoration: const BoxDecoration(
                color: Color(0xFFE8F5E9),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.history_rounded,
                size: 65,
                color: green,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Diagnosis History Yet',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: green,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Your previous plant diagnoses will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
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
          'Diagnosis History',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: background,
        foregroundColor: darkGreen,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _deleteAllDiagnoses,
            icon: const Icon(
              Icons.delete_sweep_outlined,
              color: Colors.red,
            ),
            tooltip: 'Delete all history',
          ),
        ],
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _historyFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: green,
              ),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                'Could not load diagnosis history.',
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 15,
                ),
              ),
            );
          }

          final diagnoses = snapshot.data ?? [];

          if (diagnoses.isEmpty) {
            return _buildEmptyState();
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: diagnoses.length,
            itemBuilder: (context, index) {
              final diagnosis = diagnoses[index];

              final imagePath = diagnosis['imagePath'] as String;
              final disease = diagnosis['disease'] as String;
              final confidence =
                  (diagnosis['confidence'] as num).toDouble();

              final date = DateTime.parse(
                diagnosis['date'] as String,
              );

              final progress =
                  confidence.clamp(0.0, 1.0).toDouble();

              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFE5EEE5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.file(
                        File(imagePath),
                        width: 90,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 90,
                            height: 100,
                            color: const Color(0xFFE8F5E9),
                            child: const Icon(
                              Icons.image_not_supported_outlined,
                              color: green,
                              size: 30,
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _formatDisease(disease),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: darkGreen,
                              height: 1.4,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            'Confidence: ${(confidence * 100).toStringAsFixed(2)}%',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),

                          const SizedBox(height: 6),

                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 6,
                              backgroundColor:
                                  const Color(0xFFE8F5E9),
                              valueColor:
                                  const AlwaysStoppedAnimation<Color>(
                                green,
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 13,
                                color: Colors.black45,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _formatDate(date),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black45,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    IconButton(
                      onPressed: () => _deleteDiagnosis(diagnosis),
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.red,
                      ),
                      tooltip: 'Delete diagnosis',
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}