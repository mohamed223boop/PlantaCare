import '../entities/diagnosis.dart';
import '../repositories/diagnosis_repository.dart';

class SaveDiagnosis {
  final DiagnosisRepository repository;

  SaveDiagnosis(this.repository);

  Future<void> call(Diagnosis diagnosis) {
    return repository.saveDiagnosis(diagnosis);
  }
}

class GetDiagnoses {
  final DiagnosisRepository repository;

  GetDiagnoses(this.repository);

  Future<List<Diagnosis>> call() {
    return repository.getDiagnoses();
  }
}

class DeleteDiagnosis {
  final DiagnosisRepository repository;

  DeleteDiagnosis(this.repository);

  Future<void> call(Diagnosis diagnosis) {
    return repository.deleteDiagnosis(diagnosis);
  }
}

class DeleteAllDiagnoses {
  final DiagnosisRepository repository;

  DeleteAllDiagnoses(this.repository);

  Future<void> call() {
    return repository.deleteAllDiagnoses();
  }
}