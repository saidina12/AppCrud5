# SportActu — Application Flutter CRUD

## Description
Application mobile Flutter de gestion d'articles sportifs, réalisée dans le cadre de l'Atelier Pratique 5.  
Elle effectue un CRUD complet (Créer, Lire, Modifier, Supprimer) via l'API JSONPlaceholder, avec un cache local.

---

## Structure du projet

```
lib/
  main.dart                     → Point d'entrée + thème Material 3 sombre
  router.dart                   → Routes go_router (/, /detail/:id, /formulaire)
  models/
    post.dart                   → Modèle Post avec fromJson / toJson
  services/
    api_client.dart             → Client HTTP Dio configuré
  repositories/
    post_repository.dart        → Appels API + cache SharedPreferences
    post_provider.dart          → Gestion d'état avec ChangeNotifier (Provider)
  screens/
    list_screen.dart            → Écran liste avec pull-to-refresh
    detail_screen.dart          → Écran détail + Modifier / Supprimer
    form_screen.dart            → Formulaire création et édition
test/
  widget_test.dart              → Tests unitaires du modèle Post
```

---

## API utilisée

**JSONPlaceholder** — https://jsonplaceholder.typicode.com  
Endpoint utilisé : `/posts`

| Opération | Méthode HTTP | Endpoint         |
|-----------|-------------|------------------|
| Lire tout | GET         | /posts           |
| Lire un   | GET         | /posts/:id       |
| Créer     | POST        | /posts           |
| Modifier  | PUT         | /posts/:id       |
| Supprimer | DELETE      | /posts/:id       |

---

## Persistance locale

Les articles sont mis en cache dans **SharedPreferences** (clé `posts_cache`) sous forme de JSON.  
Au démarrage, si le réseau est indisponible, les données en cache sont affichées avec un message d'avertissement.

---

## Comment lancer l'application

```bash
flutter pub get
flutter run
```

---

## Tester le CRUD complet

1. **Lire (Read)** : La liste s'affiche au démarrage. Tirer vers le bas pour rafraîchir.
2. **Créer (Create)** : Appuyer sur le bouton + (flottant). Remplir le formulaire et appuyer sur "PUBLIER L'ARTICLE".
3. **Modifier (Update)** : Cliquer sur un article → "Modifier" → modifier les champs → "ENREGISTRER".
4. **Supprimer (Delete)** : Cliquer sur un article → "Supprimer" → confirmer dans la boîte de dialogue.

---

## Choix techniques

- **State management** : Provider + ChangeNotifier
- **Navigation** : go_router
- **HTTP** : Dio
- **Cache** : SharedPreferences
- **API** : JSONPlaceholder (POST/PUT/DELETE simulés mais bien envoyés)
- **Thème** : Material 3 sombre, inspiré des interfaces de streaming sportif

---

## Commandes utiles

```bash
flutter analyze
flutter format lib
flutter test
```
