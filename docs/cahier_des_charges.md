PlantaCare — Cahier des charges

Projet : PlantaCare
Équipe : 29
Technologie principale : Flutter / Dart

1. Présentation du projet

PlantaCare est une application mobile développée avec Flutter. Elle a pour objectif d’aider les utilisateurs à identifier certaines maladies des plantes à partir de photos de leurs feuilles.

L’application utilise un modèle d’intelligence artificielle intégré pour analyser les images et proposer un résultat accompagné d’un niveau de confiance et de recommandations de soins.

2. Problématique

Les utilisateurs peuvent avoir des difficultés à reconnaître les maladies qui affectent leurs plantes. Une identification tardive ou incorrecte peut rendre leur entretien plus difficile.

PlantaCare propose une solution simple permettant d’analyser une photo de feuille et d’obtenir une première indication sur l’état de la plante.

3. Objectifs du projet

Les principaux objectifs sont :

* Permettre à l’utilisateur de sélectionner une photo d’une plante depuis sa galerie.
* Analyser l’image à l’aide d’un modèle d’intelligence artificielle.
* Afficher le résultat du diagnostic et le niveau de confiance.
* Fournir des recommandations de soins adaptées au résultat.
* Enregistrer les diagnostics précédents.
* Permettre à l’utilisateur de consulter et de supprimer son historique.

4. Utilisateurs cibles

L’application s’adresse principalement :

* Aux personnes qui possèdent des plantes et souhaitent surveiller leur état.
* Aux amateurs de jardinage.
* Aux utilisateurs qui souhaitent obtenir rapidement une première indication sur une maladie éventuelle.

Aucune création de compte n’est nécessaire pour utiliser les fonctionnalités principales de l’application.

5. Fonctionnalités principales

5.1. Page d’accueil

* Présenter l’application PlantaCare.
* Donner accès à la fonctionnalité de diagnostic.
* Donner accès à l’historique des diagnostics.

5.2. Diagnostic d’une plante

* Sélectionner une image depuis la galerie du téléphone.
* Afficher l’image sélectionnée.
* Lancer l’analyse à l’aide du modèle d’intelligence artificielle intégré.
* Afficher un indicateur de chargement pendant l’analyse.

5.3. Affichage du résultat

* Afficher l’image analysée.
* Présenter le nom de la plante et la maladie détectée, ou indiquer que la plante semble saine.
* Afficher le niveau de confiance du modèle.
* Présenter des recommandations de soins.
* Afficher un avertissement concernant les limites du diagnostic automatique.

5.4. Historique des diagnostics

* Enregistrer les résultats des diagnostics localement.
* Afficher les diagnostics précédents avec leurs images, leurs résultats, leurs niveaux de confiance et leurs dates.
* Supprimer un diagnostic individuel.
* Supprimer l’ensemble de l’historique après confirmation.

6. Technologies utilisées

Technologie	Utilisation
Flutter	Développement de l’interface mobile
Dart	Langage de programmation
TensorFlow Lite	Exécution du modèle d’intelligence artificielle
Image Picker	Sélection des images depuis la galerie
Hive	Stockage local de l’historique
Git / GitHub	Gestion et partage du code source

7. Organisation technique

Le projet est organisé en plusieurs parties :

* Presentation : contient les pages et les éléments de l’interface utilisateur.
* Services : contient les services utilisés par l’application, notamment la gestion de l’historique.
* AI Service : gère le chargement du modèle et l’analyse des images.
* Data et Domain : dossiers prévus pour organiser les données et la logique métier lorsque cela est nécessaire.

8. Contraintes du projet

* Développer une application mobile avec Flutter et Dart.
* Proposer une interface simple et facile à utiliser.
* Exécuter le modèle d’intelligence artificielle localement avec TensorFlow Lite.
* Conserver l’historique des diagnostics sur l’appareil.
* Gérer correctement les images sélectionnées et enregistrées.
* Utiliser Git et GitHub pour le suivi du développement.
* Vérifier le fonctionnement de l’application sur un appareil réel.

9. Résultat attendu

Le résultat attendu est une application mobile fonctionnelle permettant de sélectionner une image de plante, d’effectuer une analyse automatique, de consulter le résultat et les recommandations, puis de retrouver les diagnostics précédents dans un historique local.

Remarque : Les résultats fournis par le modèle d’intelligence artificielle sont des prédictions indicatives et ne remplacent pas l’avis d’un spécialiste.