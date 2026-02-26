import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/post.dart';
import '../services/api_client.dart';

class PostRepository {
  final Dio _dio = ApiClient().dio;
  static const String _cacheKey = 'posts_cache';

  static const List<Map<String, String>> _articlesFr = [
    {
      'titre': 'Les Lions du Sénégal se qualifient pour la prochaine CAN',
      'corps': 'Après une prestation remarquable lors des éliminatoires, les Lions du Sénégal ont confirmé leur place parmi les meilleures équipes africaines. Le sélectionneur national a salué l\'engagement et la détermination de ses joueurs tout au long de la campagne de qualification.',
      'image': 'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Sadio Mané revient en grande forme après sa blessure',
      'corps': 'L\'attaquant sénégalais a repris l\'entraînement collectif cette semaine après plusieurs semaines d\'absence. Son retour est accueilli avec soulagement par le staff technique qui compte sur lui pour les prochaines échéances importantes de la saison.',
      'image': 'https://images.unsplash.com/photo-1551958219-acbc595a8be7?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Le Dakar Rally 2025 bat tous les records de participation',
      'corps': 'Le célèbre rallye qui traverse l\'Afrique a enregistré cette année un nombre record de participants venus des quatre coins du monde. Les organisateurs se félicitent du succès de cet événement qui met en valeur les paysages africains.',
      'image': 'https://images.unsplash.com/photo-1568605117036-5fe5e7bab0b7?w=600&h=400&fit=crop',
    },
    {
      'titre': 'La Ligue 1 sénégalaise reprend avec de nouvelles ambitions',
      'corps': 'La reprise du championnat national s\'annonce prometteuse avec l\'arrivée de nouveaux joueurs dans les clubs de l\'élite. Les supporters espèrent une saison riche en rebondissements et en belles performances techniques sur tous les terrains.',
      'image': 'https://images.unsplash.com/photo-1529900748604-07564a03e7a6?w=600&h=400&fit=crop',
    },
    {
      'titre': 'L\'équipe nationale féminine remporte le tournoi UFOA',
      'corps': 'En remportant ce tournoi régional, les Lionnes ont démontré leur progression remarquable sur la scène continentale. Cette victoire est le fruit d\'un travail acharné et d\'une préparation rigoureuse menée par le staff technique.',
      'image': 'https://images.unsplash.com/photo-1517466787929-bc90951d0974?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Aliou Cissé renouvelle son contrat jusqu\'en 2026',
      'corps': 'La fédération de football a annoncé la prolongation du contrat du sélectionneur national pour deux années supplémentaires. Cette décision témoigne de la confiance accordée au technicien qui a conduit l\'équipe vers de nombreux succès.',
      'image': 'https://images.unsplash.com/photo-1431324155629-1a6deb1dec8d?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Le stade Léopold Sédar Senghor rénové pour les grandes compétitions',
      'corps': 'Les travaux de rénovation du stade national touchent à leur fin. L\'infrastructure modernisée pourra accueillir jusqu\'à 60 000 spectateurs dans des conditions optimales de sécurité et de confort pour les grandes compétitions.',
      'image': 'https://images.unsplash.com/photo-1556056504-5c7696c4c28d?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Handball : le Sénégal champion d\'Afrique pour la 3ème fois',
      'corps': 'La sélection nationale de handball a réalisé un parcours sans faute lors du dernier championnat d\'Afrique. Cette troisième consécration continentale place définitivement le Sénégal parmi les grandes nations mondiales de ce sport.',
      'image': 'https://images.unsplash.com/photo-1612872087720-bb876e2e67d1?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Basket-ball : l\'AS Dakar domine le championnat continental',
      'corps': 'L\'AS Dakar confirme sa domination sur le basketball continental avec une nouvelle victoire en finale du tournoi. L\'équipe emmenée par ses stars locales et étrangères a livré un spectacle de haute qualité tout au long de la compétition.',
      'image': 'https://images.unsplash.com/photo-1546519638-68e109498ffc?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Lutte sénégalaise : Reug Reug prépare son retour au pays',
      'corps': 'Le champion de lutte sénégalaise prépare son grand retour après une aventure remarquée en MMA aux États-Unis. Les amateurs de lutte sénégalaise attendent avec impatience de revoir leur idole sur le sable sacré de l\'arène.',
      'image': 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Football : le championnat local attire de nouveaux investisseurs',
      'corps': 'Plusieurs grands groupes d\'investissement ont manifesté leur intérêt pour le développement du football local sénégalais. Ces partenariats pourraient transformer durablement le paysage footballistique du pays dans les prochaines années.',
      'image': 'https://images.unsplash.com/photo-1508098682722-e99c43a406b2?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Athlétisme : trois médailles pour le Sénégal aux championnats d\'Afrique',
      'corps': 'Les athlètes sénégalais ont brillé lors des championnats d\'Afrique d\'athlétisme en remportant trois médailles dont une en or. Ces résultats confirment la montée en puissance du Sénégal sur la scène continentale de l\'athlétisme.',
      'image': 'https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Tennis : l\'Open de Dakar rassemble les meilleurs joueurs africains',
      'corps': 'L\'Open de Dakar de tennis réunit cette année les meilleurs joueurs africains dans une compétition de haut niveau. L\'événement contribue au rayonnement du tennis sénégalais et attire de nombreux touristes sportifs dans la capitale.',
      'image': 'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Natation : nouveau record national établi à Dakar',
      'corps': 'Un nageur sénégalais a établi un nouveau record national lors des championnats organisés à Dakar cette semaine. Cette performance ouvre des perspectives intéressantes pour les prochaines compétitions continentales et les qualifications olympiques.',
      'image': 'https://images.unsplash.com/photo-1530549387789-4c1017266635?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Rugby : le Sénégal intègre l\'élite africaine pour la première fois',
      'corps': 'Pour la première fois de son histoire, l\'équipe nationale de rugby du Sénégal accède à la division d\'élite africaine. Une belle récompense pour des années de travail acharné et de développement de la discipline à travers tout le pays.',
      'image': 'https://images.unsplash.com/photo-1587280501635-68a0e82cd5ff?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Judo : la fédération lance un programme de détection des talents',
      'corps': 'La fédération sénégalaise de judo lance un ambitieux programme de détection des jeunes talents dans toutes les régions du pays. L\'objectif est de former la prochaine génération de champions olympiques qui représenteront le Sénégal.',
      'image': 'https://images.unsplash.com/photo-1555597673-b21d5c935865?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Volley-ball : l\'équipe nationale prépare les qualifications olympiques',
      'corps': 'L\'équipe nationale de volley-ball entame une préparation intensive en vue des qualifications pour les prochains Jeux Olympiques. Le staff technique a mis en place un programme exigeant pour atteindre le niveau requis.',
      'image': 'https://images.unsplash.com/photo-1592656094267-764a45160876?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Cyclisme : le Tour du Sénégal revient après 10 ans d\'absence',
      'corps': 'La grande course cycliste nationale fait son grand retour après une décennie d\'interruption. Des équipes africaines et internationales ont déjà confirmé leur participation à cet événement qui traversera les principales régions du pays.',
      'image': 'https://images.unsplash.com/photo-1541625602330-2277a4c46182?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Football féminin : partenariat avec la FIFA pour les infrastructures',
      'corps': 'Un accord de partenariat entre la fédération sénégalaise de football féminin et la FIFA a été signé pour développer les infrastructures et la formation des joueuses à travers tout le territoire national.',
      'image': 'https://images.unsplash.com/photo-1518604666860-9ed391f76460?w=600&h=400&fit=crop',
    },
    {
      'titre': 'Boxe : un champion sénégalais défie le titre mondial WBC',
      'corps': 'Un boxeur sénégalais a décroché le droit de challenger le champion du monde WBC lors d\'un gala de boxe organisé à Las Vegas. Sa préparation est en cours et il compte bien rapporter la ceinture au Sénégal.',
      'image': 'https://images.unsplash.com/photo-1549719386-74dfcbf7dbed?w=600&h=400&fit=crop',
    },
  ];

  Post _construirePost(Map<String, dynamic> apiData, int index) {
    final i = index % _articlesFr.length;
    return Post(
      id: apiData['id'],
      titre: _articlesFr[i]['titre']!,
      corps: _articlesFr[i]['corps']!,
      userId: apiData['userId'] ?? 1,
      imageUrl: _articlesFr[i]['image']!,
    );
  }

  Future<List<Post>> getAll() async {
    try {
      final response = await _dio.get('/posts', queryParameters: {'_limit': 20});
      final List data = response.data;
      final posts = List.generate(data.length, (i) => _construirePost(data[i], i));
      await _sauvegarderCache(posts);
      return posts;
    } catch (e) {
      final cached = await _lireCache();
      if (cached.isNotEmpty) return cached;
      rethrow;
    }
  }

  Future<Post> getById(int id) async {
    final cached = await _lireCache();
    final found = cached.where((p) => p.id == id).toList();
    if (found.isNotEmpty) return found.first;
    try {
      final response = await _dio.get('/posts/$id');
      return _construirePost(response.data, id - 1);
    } catch (e) {
      rethrow;
    }
  }

  Future<Post> create(Post post) async {
    final response = await _dio.post('/posts', data: {
      'title': post.titre,
      'body': post.corps,
      'userId': 1,
    });
    return post.copyWith(id: response.data['id'] ?? 101);
  }

  Future<Post> update(int id, Post post) async {
    await _dio.put('/posts/$id', data: {
      'title': post.titre,
      'body': post.corps,
      'userId': 1,
    });
    return post.copyWith(id: id);
  }

  Future<void> delete(int id) async {
    await _dio.delete('/posts/$id');
  }

  Future<void> _sauvegarderCache(List<Post> posts) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(posts.map((p) => {
      'id': p.id,
      'title': p.titre,
      'body': p.corps,
      'userId': p.userId,
      'imageUrl': p.imageUrl,
    }).toList());
    await prefs.setString(_cacheKey, jsonString);
  }

  Future<List<Post>> _lireCache() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_cacheKey);
    if (jsonString == null) return [];
    final List data = jsonDecode(jsonString);
    return data.map((e) => Post.fromJson(e)).toList();
  }
}
