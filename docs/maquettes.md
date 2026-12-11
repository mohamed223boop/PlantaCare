PlantaCare — Maquettes de l’application

Projet : PlantaCare
Équipe : 29
Technologie : Flutter / Dart

1. Maquette de la page d’accueil (Home Page)

Description

La page d’accueil est la première interface affichée lorsque l’utilisateur ouvre l’application. Elle présente PlantaCare et permet d’accéder facilement aux fonctionnalités principales.

Éléments de l’interface

* Logo et nom de l’application PlantaCare.
* Message de bienvenue : « WELCOME TO PLANTACARE ».
* Titre : « Keep your plants healthy and happy. »
* Présentation de l’application comme assistant de soin des plantes.
* Section « What you can do » présentant les fonctionnalités :
    * Détecter les maladies des plantes.
    * Obtenir des recommandations de soins.
    * Consulter l’historique des diagnostics.
* Bouton « Start Diagnosis » pour commencer un diagnostic.
* Bouton « Diagnosis History » pour consulter l’historique.

Navigation

L’utilisateur peut accéder à la page de diagnostic ou à la page d’historique à partir de cette interface.

2. Maquette de la page de diagnostic (Diagnosis Page)

Description

Cette page permet à l’utilisateur de sélectionner une image d’une feuille afin d’effectuer un diagnostic à l’aide du modèle d’intelligence artificielle intégré.

Éléments de l’interface

* Barre supérieure avec le titre « Plant Diagnosis ».
* Titre : « Check your plant health ».
* Texte explicatif sur le diagnostic.
* Zone d’affichage de l’image sélectionnée.
* Message « No image selected » lorsqu’aucune image n’est choisie.
* Conseils pour prendre une bonne photo de la plante.
* Bouton « Choose Plant Image » pour sélectionner une image depuis la galerie.
* Bouton « Diagnose Plant » qui apparaît après la sélection d’une image.
* Indicateur de chargement et message « Analyzing your plant… » pendant l’analyse.

Fonctionnement

1. L’utilisateur sélectionne une image depuis la galerie.
2. L’image sélectionnée s’affiche dans la zone prévue.
3. L’utilisateur appuie sur « Diagnose Plant ».
4. Le modèle d’intelligence artificielle analyse l’image.
5. Le résultat est enregistré dans l’historique et affiché sur la page suivante.

3. Maquette de la page de résultat (Diagnosis Result Page)

Description

Cette page affiche le résultat de l’analyse effectuée sur l’image sélectionnée par l’utilisateur.

Éléments de l’interface

* Barre supérieure avec le titre « Diagnosis Result ».
* Image de la plante analysée.
* Message indiquant si la plante semble saine ou si une maladie a été détectée.
* Informations sur le diagnostic :
    * Nom de la plante.
    * Nom de la maladie ou état de la plante.
    * Niveau de confiance du modèle (Confidence).
* Barre de progression représentant le niveau de confiance.
* Section « Care Recommendations » contenant des conseils adaptés au résultat.
* Avertissement précisant que la prédiction de l’intelligence artificielle ne constitue pas un diagnostic professionnel.
* Bouton « Back to Home » pour revenir à la page d’accueil.

Fonctionnement

Après l’analyse, l’application transmet les informations obtenues à cette page afin de présenter le résultat et les recommandations correspondantes.

4. Maquette de la page d’historique (Diagnosis History Page)

Description

Cette page permet à l’utilisateur de consulter les diagnostics précédemment effectués et enregistrés localement dans l’application.

Éléments de l’interface

* Barre supérieure avec le titre « Diagnosis History ».
* Bouton permettant de supprimer tout l’historique.
* Liste des diagnostics enregistrés.
* Pour chaque diagnostic :
    * Image de la plante.
    * Nom de la maladie détectée.
    * Niveau de confiance du modèle.
    * Barre de progression.
    * Date du diagnostic.
    * Bouton de suppression du diagnostic.

État vide

Lorsqu’aucun diagnostic n’est enregistré, l’application affiche :

* Une icône d’historique.
* Le message « No Diagnosis History Yet ».
* Un texte indiquant que les anciens diagnostics apparaîtront ici.

Fonctionnement

Les diagnostics sont enregistrés localement à l’aide de Hive. L’utilisateur peut supprimer un seul diagnostic ou supprimer tout l’historique après confirmation.

5. Navigation générale

Les quatre interfaces principales de PlantaCare sont liées entre elles :

* Home Page : accès au diagnostic et à l’historique.
* Diagnosis Page : sélection et analyse d’une image.
* Diagnosis Result Page : affichage du résultat et des recommandations.
* Diagnosis History Page : consultation et suppression des anciens diagnostics.

Ces maquettes décrivent l’organisation et les principales fonctionnalités des interfaces de l’application PlantaCare.