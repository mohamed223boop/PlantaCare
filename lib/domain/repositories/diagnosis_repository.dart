import '../entities/diagnosis.dart';

abstract class DiagnosisRepository {
  Future<void> saveDiagnosis(Diagnosis diagnosis);

  Future<List<Diagnosis>> getDiagnoses();

  Future<void> deleteDiagnosis(Diagnosis diagnosis);

  Future<void> deleteAllDiagnoses();
}