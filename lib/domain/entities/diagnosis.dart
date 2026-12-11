class Diagnosis {
  final int? id;
  final String disease;
  final double confidence;
  final String imagePath;
  final DateTime date;

  const Diagnosis({
    this.id,
    required this.disease,
    required this.confidence,
    required this.imagePath,
    required this.date,
  });
}