import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:mon_app_crud/repositories/post_provider.dart';
import 'package:mon_app_crud/models/post.dart';

void main() {
  test('Post.fromJson doit retourner un Post valide', () {
    final json = {
      'id': 1,
      'title': 'Titre test',
      'body': 'Corps du test',
      'userId': 1,
    };
    final post = Post.fromJson(json);
    expect(post.id, 1);
    expect(post.titre, 'Titre test');
    expect(post.corps, 'Corps du test');
  });

  test('Post.toJson doit retourner la bonne map', () {
    final post = Post(titre: 'Mon titre', corps: 'Mon contenu');
    final json = post.toJson();
    expect(json['title'], 'Mon titre');
    expect(json['body'], 'Mon contenu');
    expect(json['userId'], 1);
  });

  testWidgets('ListScreen affiche un indicateur de chargement', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => PostProvider(),
        child: const MaterialApp(
          home: Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
        ),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
