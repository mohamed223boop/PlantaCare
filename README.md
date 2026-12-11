🌿 PlantaCare

Application mobile de détection des maladies des plantes à l’aide de l’intelligence artificielle.

1. Présentation

PlantaCare est une application mobile développée avec Flutter. Elle permet aux utilisateurs d’analyser des images de feuilles de plantes afin d’obtenir une prédiction sur leur état de santé.

L’application utilise un modèle d’intelligence artificielle intégré, exécuté localement avec TensorFlow Lite.

2. Fonctionnalités principales

* Diagnostic intelligent : sélectionner une image depuis la galerie et analyser la plante.
* Résultat du diagnostic : afficher le nom de la plante, la maladie détectée et le niveau de confiance.
* Recommandations : proposer des conseils de soins selon le résultat.
* Historique : consulter les diagnostics précédents.
* Gestion de l’historique : supprimer un diagnostic ou vider tout l’historique.

3. Technologies utilisées

Technologie	Rôle
Flutter	Développement de l’application mobile
Dart	Langage de programmation
TensorFlow Lite	Exécution du modèle d’intelligence artificielle
Image Picker	Sélection des images
Hive	Stockage local des diagnostics
Git / GitHub	Gestion du code source

4. Organisation du projet

lib/
├── ai_service.dart
├── main.dart
├── data/
├── domain/
├── presentation/
│   ├── pages/
│   │   ├── home_page.dart
│   │   ├── diagnosis_page.dart
│   │   ├── result_page.dart
│   │   └── history_page.dart
│   └── widgets/
└── services/
    └── diagnosis_history_service.dart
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
* Dart compatible avec la version de Flutter utilisée.
* Android Studio ou un environnement de développement compatible.

Étapes

1. Cloner le dépôt :

git clone https://github.com/mohamed223boop/PlantaCare.git

2. Accéder au dossier du projet :

cd PlantaCare

3. Installer les dépendances :

flutter pub get

4. Lancer l’application :

flutter run

6. Tests

Pour exécuter les tests du projet :

flutter test

Pour analyser le code :

flutter analyze

7. Stockage des données

Les résultats des diagnostics sont enregistrés localement à l’aide de Hive. L’application ne nécessite pas de création de compte pour accéder à ses fonctionnalités principales.

8. Équipe

Équipe 29

Projet réalisé dans le cadre du mini-projet de développement mobile.

9. Avertissement

Les résultats fournis par le modèle d’intelligence artificielle sont des prédictions indicatives. Ils ne remplacent pas un diagnostic professionnel.