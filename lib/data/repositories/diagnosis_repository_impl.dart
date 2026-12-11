import '../../domain/entities/diagnosis.dart';
import '../../domain/repositories/diagnosis_repository.dart';
import '../datasources/diagnosis_local_data_source.dart';

class DiagnosisRepositoryImpl implements DiagnosisRepository {
  final DiagnosisLocalDataSource dataSource;

  DiagnosisRepositoryImpl(this.dataSource);

  @override
  Future<void> saveDiagnosis(Diagnosis diagnosis) async {
    await dataSource.saveDiagnosis(diagnosis);
  }

  @override
  Future<List<Diagnosis>> getDiagnoses() async {
    final records = await dataSource.getDiagnoses();

    return records.map((item) {
      return Diagnosis(
        id: item['id'] as int,
        disease: item['disease'] as String,
        confidence: (item['confidence'] as num).toDouble(),
        imagePath: item['imagePath'] as String,
        date: DateTime.parse(item['date'] as String),
      );
    }).toList();
  }

  @override
  Future<void> deleteDiagnosis(Diagnosis diagnosis) async {
    if (diagnosis.id != null) {
      await dataSource.deleteDiagnosis(diagnosis.id!);
    }
  }

  @override
  Future<void> deleteAllDiagnoses() async {
    await dataSource.deleteAllDiagnoses();
  }
}