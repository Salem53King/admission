# Movies App

Application Flutter permettant de consulter, rechercher et gérer une liste de films. Le projet a été réalisé dans le cadre d'un apprentissage de Flutter et met en pratique la navigation, les formulaires, la gestion d'état, le responsive design, les thèmes clair et sombre, les widgets réutilisables ainsi que les tests.

## 1. Présentation du projet

Movies App est une application mobile et desktop développée avec Flutter.

L'application permet à l'utilisateur de :

* consulter une liste de films ;
* rechercher un film par son titre ;
* filtrer dynamiquement les résultats ;
* consulter les détails d'un film ;
* ajouter un nouveau film ;
* sélectionner une image parmi les assets disponibles ;
* naviguer entre plusieurs écrans ;
* activer ou désactiver le mode sombre ;
* utiliser l'application sur différentes tailles d'écran ;
* exécuter des tests unitaires et des tests de widgets.

Le projet utilise une architecture séparant les modèles, les données, le repository, les écrans et les widgets réutilisables.

---

## 2. Technologies utilisées

* Flutter
* Dart
* Material Design
* GoRouter
* Flutter Test
* Git et GitHub
* GitHub Actions pour l'intégration continue

---

## 3. Fonctionnalités

### 3.1 Écran d'accueil

L'écran d'accueil (`HomeScreen`) constitue l'écran principal de l'application.

Il présente les films sous forme de grille.

Chaque carte de film affiche :

* le titre ;
* l'image ;
* le genre ;
* la note.

L'utilisateur peut sélectionner une carte pour accéder à l'écran de détail.

L'écran contient également :

* un bouton d'ajout de film ;
* un bouton de changement de thème ;
* un bouton d'accès aux paramètres ;
* une barre de recherche.

---

### 3.2 Recherche et filtrage

La recherche permet de filtrer les films en fonction du titre.

Le filtrage est effectué dynamiquement lors de la saisie de l'utilisateur.

La recherche ne tient pas compte de la casse.

Exemple :

```text
Recherche : avengers

Avengers    → affiché
Titanic     → masqué
Hulk        → masqué
Iron Man    → masqué
Batman      → masqué
```

Cette fonctionnalité est directement intégrée à l'écran d'accueil afin de permettre à l'utilisateur de rechercher les films sans changer d'écran.

---

### 3.3 Écran de détail

L'écran `DetailScreen` affiche les informations détaillées du film sélectionné.

Il présente notamment :

* l'image du film ;
* le titre ;
* le genre ;
* la note ;
* l'année de sortie.

La navigation vers cet écran utilise `GoRouter`.

L'identifiant du film est transmis dans l'URL avec un paramètre de chemin :

```text
/movies/:id
```

Le repository récupère ensuite le film correspondant à cet identifiant.

Si aucun film ne correspond à l'identifiant fourni, l'application affiche :

```text
Film introuvable
```

---

### 3.4 Ajout d'un film

L'écran `AddMovieScreen` permet d'ajouter un nouveau film.

Le formulaire contient plusieurs champs :

* titre ;
* note ;
* année ;
* genre ;
* image.

Les champs sont validés avant l'ajout.

#### Validation du titre

Le titre est obligatoire.

#### Validation de la note

La note :

* doit être renseignée ;
* doit être un nombre ;
* doit être comprise entre 0 et 5.

#### Validation de l'année

L'année :

* doit être renseignée ;
* doit être un entier ;
* doit être supérieure ou égale à 1900.

#### Validation du genre

Le genre est obligatoire.

#### Validation de l'image

L'utilisateur doit sélectionner une image parmi les images disponibles dans les assets de l'application.

Les chemins disponibles sont regroupés dans :

```text
lib/data/movie_images.dart
```

Cela évite de saisir manuellement le chemin de l'image.

---

## 4. Gestion des images

Les images utilisées par l'application sont stockées dans :

```text
assets/images/
```

Exemple :

```text
assets/
└── images/
    ├── avengers.jpg
    ├── titanic.jpg
    ├── hulk.jpg
    ├── ironman.jpg
    └── batman.jpg
```

Les images sont déclarées dans `pubspec.yaml` :

```yaml
flutter:
  uses-material-design: true

  assets:
    - assets/images/
```

La liste des images disponibles pour le formulaire est centralisée dans :

```text
lib/data/movie_images.dart
```

---

## 5. Gestion du thème

L'application prend en charge deux thèmes :

* thème clair ;
* thème sombre.

L'état du thème est géré au niveau de `MyApp`.

Le mode actif est transmis à `MaterialApp.router` grâce à :

```dart
themeMode: isDarkMode
    ? ThemeMode.dark
    : ThemeMode.light,
```

L'utilisateur peut changer le thème :

* depuis l'écran d'accueil ;
* depuis l'écran `SettingsScreen`.

L'écran des paramètres contient un `Switch` permettant d'activer ou de désactiver le mode sombre.

---

## 6. Responsive design

L'application adapte automatiquement la grille des films à la largeur disponible.

La configuration actuelle est :

| Largeur de l'écran | Nombre de colonnes |
| ------------------ | -----------------: |
| Moins de 600 px    |                  2 |
| 600 à 899 px       |                  3 |
| 900 px et plus     |                  4 |

La grille utilise `LayoutBuilder` afin d'adapter son nombre de colonnes.

Cette approche permet à l'application de s'adapter aux écrans de smartphones, tablettes et écrans plus larges.

---

## 7. Navigation

La navigation est gérée avec `GoRouter`.

Les principales routes sont :

| Route         | Écran          |
| ------------- | -------------- |
| `/`           | HomeScreen     |
| `/movies/:id` | DetailScreen   |
| `/add`        | AddMovieScreen |
| `/settings`   | SettingsScreen |

Le paramètre `:id` permet d'identifier le film à afficher dans l'écran de détail.

Exemple :

```text
/movies/1
```

---

## 8. Architecture du projet

La structure principale du projet est organisée comme suit :

```text
lib/
├── data/
│   ├── movie_data.dart
│   └── movie_images.dart
│
├── models/
│   └── movie.dart
│
├── repositories/
│   └── movie_repository.dart
│
├── screens/
│   ├── home_screen.dart
│   ├── detail_screen.dart
│   ├── add_movie_screen.dart
│   └── settings_screen.dart
│
├── widgets/
│   ├── movie_card.dart
│   ├── movie_search_bar.dart
│   └── movie_rating.dart
│
├── router.dart
└── main.dart

test/
├── filter_test.dart
├── movie_card_test.dart
├── movie_model_test.dart
├── movie_repository_test.dart
├── search_test.dart
├── test2.dart
└── widget_test.dart
```

---

## 9. Modèle `Movie`

Le modèle `Movie` représente un film.

Il contient notamment :

```text
id
title
rating
imageUrl
year
genre
```

L'identifiant permet de retrouver un film spécifique dans le repository.

---

## 10. Repository

Le projet utilise `MovieRepository` pour séparer l'accès aux données de l'interface utilisateur.

Le repository permet notamment de :

* récupérer les films ;
* ajouter un film ;
* rechercher un film par son identifiant.

La liste interne du repository est protégée afin d'éviter qu'un écran modifie directement la collection de données.

La méthode `getMovies()` retourne une liste non modifiable.

Cette séparation permet d'éviter que les widgets manipulent directement la source de données.

---

## 11. Widgets réutilisables

Plusieurs widgets ont été séparés afin d'améliorer la réutilisabilité et la maintenabilité.

### MovieCard

Responsable de l'affichage d'un film dans la grille.

### MovieSearchBar

Responsable de la saisie de recherche.

### MovieRating

Responsable de l'affichage de la note du film.

Ces widgets peuvent être réutilisés dans différents écrans de l'application.

---

## 12. Tests

Le projet contient des tests unitaires et des tests de widgets.

Les tests sont regroupés dans le dossier :

```text
test/
```

Les tests couvrent notamment :

* le modèle `Movie` ;
* le repository ;
* l'affichage de `MovieCard` ;
* la recherche ;
* le filtrage ;
* les widgets Flutter.

### Exécuter tous les tests

Depuis la racine du projet :

```bash
flutter test
```

Tous les tests doivent être validés avant une soumission.

---

## 13. Analyse du code

L'analyse statique de Dart peut être exécutée avec :

```bash
flutter analyze
```

Cette commande permet de détecter notamment :

* les erreurs de compilation ;
* les imports inutilisés ;
* certaines incohérences de code ;
* les problèmes signalés par l'analyseur Dart.

---

## 14. Installation

### Prérequis

Installer :

* Flutter ;
* Dart, fourni avec Flutter ;
* Android Studio ou un autre environnement compatible Flutter ;
* Git.

Vérifier l'installation de Flutter avec :

```bash
flutter doctor
```

---

## 15. Installation du projet

Cloner le dépôt :

```bash
git clone <URL_DU_DEPOT>
```

Entrer dans le projet :

```bash
cd project1
```

Installer les dépendances :

```bash
flutter pub get
```

---

## 16. Lancer l'application

Pour lancer l'application sur un appareil ou un émulateur :

```bash
flutter run
```

Pour choisir un appareil disponible :

```bash
flutter devices
```

puis :

```bash
flutter run -d <device_id>
```

---

## 17. Vérification du responsive design

Pour vérifier le comportement responsive :

1. lancer l'application sur un smartphone ;
2. tester une largeur inférieure à 600 px ;
3. tester une largeur comprise entre 600 et 899 px ;
4. tester une largeur supérieure ou égale à 900 px.

Le nombre de colonnes de la grille doit automatiquement s'adapter à la largeur disponible.

---

## 18. Intégration continue

Le projet utilise GitHub Actions pour automatiser les vérifications.

Le workflow est situé dans :

```text
.github/
└── workflows/
    └── flutter.yml
```

À chaque `push` sur la branche principale ou lors d'une pull request, le workflow exécute notamment :

```bash
flutter pub get
flutter analyze
flutter test
```

Cela permet de vérifier automatiquement la qualité du code et le fonctionnement des tests.

---

## 19. Captures d'écran

Les captures d'écran peuvent être ajoutées dans le dossier :

```text
screenshots/
```

Exemple :

```text
screenshots/
├── home.jpeg
├── search.jpeg
├── detail.jpeg
├── add_movie.jpeg
└── dark_mode.jpeg
```

Elles peuvent ensuite être intégrées au README avec la syntaxe Markdown :

```markdown
![Écran d'accueil](screenshots/home.jpeg)

![Recherche](screenshots/search.jpeg)

![Détail d'un film](screenshots/detail.jpeg)

![Ajout d'un film](screenshots/add_movie.jpeg)

![Mode sombre](screenshots/dark_mode.jpeg)
```

Ces captures permettent de documenter visuellement les principales fonctionnalités de l'application.

---

## 20. Objectifs pédagogiques

Ce projet permet de mettre en pratique plusieurs notions importantes de Flutter :

* création d'interfaces avec les widgets ;
* différence entre `StatelessWidget` et `StatefulWidget` ;
* gestion d'état avec `setState()` ;
* formulaires et validation ;
* navigation avec `GoRouter` ;
* paramètres de route ;
* modèles de données ;
* repository ;
* widgets réutilisables ;
* recherche et filtrage ;
* gestion des thèmes ;
* responsive design ;
* tests unitaires ;
* tests de widgets ;
* analyse statique ;
* intégration continue avec GitHub Actions.

---
