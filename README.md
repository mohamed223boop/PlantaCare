PlantaCare 🌱

Application mobile de détection des maladies des plantes à l’aide de l’intelligence artificielle.

1. Présentation

PlantaCare est une application mobile développée avec Flutter. Elle permet aux utilisateurs d’analyser des images de feuilles de plantes afin d’obtenir une prédiction sur leur état de santé.

L’application utilise un modèle d’intelligence artificielle intégré, exécuté localement grâce à TensorFlow Lite. Aucune connexion à un service externe d’intelligence artificielle n’est nécessaire pour effectuer un diagnostic.

2. Fonctionnalités principales

* Diagnostic intelligent : sélectionner une image de feuille depuis la galerie et lancer son analyse.
* Résultat du diagnostic : afficher la plante identifiée, la maladie prédite et le niveau de confiance du modèle.
* Recommandations : proposer des conseils de soins en fonction du résultat obtenu.
* Historique : consulter les diagnostics précédemment effectués.
* Gestion de l’historique : supprimer un diagnostic ou supprimer tout l’historique.

3. Technologies utilisées

Technologie	Rôle
Flutter	Développement de l’application mobile
Dart	Langage de programmation
TensorFlow Lite	Exécution du modèle d’intelligence artificielle
Image Picker	Sélection des images depuis la galerie
Hive	Stockage local des diagnostics
Path Provider	Accès au répertoire de stockage de l’application
Git / GitHub	Gestion et partage du code source

4. Architecture et organisation du projet

Le projet utilise une organisation en couches séparant la présentation, la logique métier et l’accès aux données.

lib/
├── main.dart
├── data/
│   ├── datasources/
│   │   ├── ai_service.dart
│   │   └── diagnosis_local_data_source.dart
│   └── repositories/
│       └── diagnosis_repository_impl.dart
├── domain/
│   ├── entities/
│   │   └── diagnosis.dart
│   ├── repositories/
│   │   └── diagnosis_repository.dart
│   └── usecases/
│       └── diagnosis_usecases.dart
└── presentation/
    ├── pages/
    │   ├── home_page.dart
    │   ├── diagnosis_page.dart
    │   ├── result_page.dart
    │   └── history_page.dart
    └── widgets/
assets/
├── plantacare_model.tflite
└── plantacare_labels.json
docs/
├── cahier_des_charges.md
├── maquettes.md
└── user_stories.md

5. Installation et exécution

Prérequis

* Flutter installé.
* Dart compatible avec la version du SDK utilisée.
* Android Studio ou un environnement de développement compatible.
* Un émulateur Android ou un appareil Android pour tester l’application.

Étapes d’installation

1. Cloner le dépôt GitHub :

git clone https://github.com/mohamed223boop/PlantaCare.git

2. Accéder au dossier du projet :

cd PlantaCare

3. Installer les dépendances :

flutter pub get

4. Lancer l’application :

flutter run

6. Tests et analyse du code

Pour exécuter les tests :

flutter test

Pour exécuter les tests avec génération du rapport de couverture :

flutter test --coverage

Pour analyser le code et détecter les erreurs :

flutter analyze

7. Stockage des données

Les diagnostics sont enregistrés localement à l’aide de Hive. Les images associées aux diagnostics sont conservées dans le répertoire de documents de l’application.

L’application ne nécessite pas la création d’un compte utilisateur. Les fonctionnalités principales sont accessibles sans authentification.

8. Équipe du projet

Équipe 29

Projet réalisé dans le cadre du mini-projet de développement mobile.

Membres du projet :

- Mohammed Tlaghi  — GitHub : [@mohamed223boop](https://github.com/mohamed223boop)
- Khaoula Tlaghi — GitHub : [@tlaghikhaoula24-lab](https://github.com/tlaghikhaoula24-lab)

9. Avertissement

Les résultats fournis par le modèle d’intelligence artificielle sont des prédictions indicatives. Ils ne remplacent pas l’avis d’un spécialiste en santé des plantes.