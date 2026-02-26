import 'package:flutter/material.dart';
import '../models/post.dart';
import '../repositories/post_repository.dart';

enum EtatChargement { initial, chargement, succes, erreur }

class PostProvider extends ChangeNotifier {
  final PostRepository _repo = PostRepository();

  List<Post> posts = [];
  Post? postSelectionne;
  EtatChargement etat = EtatChargement.initial;
  String messageErreur = '';
  bool depuisCache = false;

  Future<void> chargerPosts() async {
    etat = EtatChargement.chargement;
    depuisCache = false;
    notifyListeners();
    try {
      posts = await _repo.getAll();
      etat = EtatChargement.succes;
    } catch (e) {
      etat = EtatChargement.erreur;
      messageErreur = 'Erreur réseau. Affichage depuis le cache.';
      depuisCache = true;
    }
    notifyListeners();
  }

  Future<void> chargerPostParId(int id) async {
    etat = EtatChargement.chargement;
    notifyListeners();
    try {
      postSelectionne = await _repo.getById(id);
      etat = EtatChargement.succes;
    } catch (e) {
      etat = EtatChargement.erreur;
      messageErreur = 'Impossible de charger cet article.';
    }
    notifyListeners();
  }

  Future<bool> creerPost(Post post) async {
    try {
      final nouveau = await _repo.create(post);
      posts.insert(0, nouveau.copyWith(id: (posts.first.id ?? 0) + 1));
      notifyListeners();
      return true;
    } catch (e) {
      messageErreur = 'Erreur lors de la création.';
      return false;
    }
  }

  Future<bool> modifierPost(int id, Post post) async {
    try {
      await _repo.update(id, post);
      final index = posts.indexWhere((p) => p.id == id);
      if (index != -1) {
        posts[index] = post.copyWith(id: id);
      }
      postSelectionne = post.copyWith(id: id);
      notifyListeners();
      return true;
    } catch (e) {
      messageErreur = 'Erreur lors de la modification.';
      return false;
    }
  }

  Future<bool> supprimerPost(int id) async {
    try {
      await _repo.delete(id);
      posts.removeWhere((p) => p.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      messageErreur = 'Erreur lors de la suppression.';
      return false;
    }
  }
}
