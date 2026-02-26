import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../models/post.dart';
import '../repositories/post_provider.dart';

class FormScreen extends StatefulWidget {
  final Post? postExistant;
  const FormScreen({super.key, this.postExistant});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titreController;
  late TextEditingController _corpsController;
  bool _enCours = false;

  bool get estEdition => widget.postExistant != null;

  @override
  void initState() {
    super.initState();
    _titreController = TextEditingController(text: widget.postExistant?.titre ?? '');
    _corpsController = TextEditingController(text: widget.postExistant?.corps ?? '');
  }

  @override
  void dispose() {
    _titreController.dispose();
    _corpsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0D0D),
        leading: GestureDetector(
          onTap: () => context.go(estEdition ? '/detail/${widget.postExistant!.id}' : '/'),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.white),
          ),
        ),
        title: Row(
          children: [
            Container(
              width: 3,
              height: 18,
              decoration: BoxDecoration(
                color: const Color(0xFFFF2D55),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              estEdition ? 'MODIFIER L\'ARTICLE' : 'NOUVEL ARTICLE',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 16,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (estEdition && widget.postExistant!.imageUrl.isNotEmpty)
                  Container(
                    height: 160,
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          widget.postExistant!.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(color: const Color(0xFF1A1A1A)),
                        ),
                        Container(
                          color: Colors.black.withOpacity(0.4),
                          child: const Center(
                            child: Text('Image de l\'article',
                                style: TextStyle(color: Colors.white54, fontSize: 13)),
                          ),
                        ),
                      ],
                    ),
                  ),
                const Text('TITRE DE L\'ARTICLE',
                    style: TextStyle(color: Color(0xFF666666), fontSize: 11, letterSpacing: 1.5)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _titreController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Ex : Les Lions du Sénégal remportent...',
                    hintStyle: TextStyle(color: Color(0xFF444444)),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Le titre est obligatoire';
                    if (v.trim().length < 5) return 'Le titre doit contenir au moins 5 caractères';
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                const Text('CONTENU DE L\'ARTICLE',
                    style: TextStyle(color: Color(0xFF666666), fontSize: 11, letterSpacing: 1.5)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _corpsController,
                  style: const TextStyle(color: Colors.white),
                  maxLines: 8,
                  decoration: const InputDecoration(
                    hintText: 'Rédigez le contenu complet de l\'article ici...',
                    hintStyle: TextStyle(color: Color(0xFF444444)),
                    alignLabelWithHint: true,
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Le contenu est obligatoire';
                    if (v.trim().length < 10) return 'Le contenu doit contenir au moins 10 caractères';
                    return null;
                  },
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _enCours ? null : _soumettre,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF2D55),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: _enCours
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                          )
                        : Text(
                            estEdition ? 'ENREGISTRER LES MODIFICATIONS' : 'PUBLIER L\'ARTICLE',
                            style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _soumettre() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _enCours = true);

    final provider = context.read<PostProvider>();
    final post = Post(
      titre: _titreController.text.trim(),
      corps: _corpsController.text.trim(),
      imageUrl: widget.postExistant?.imageUrl ?? 'https://picsum.photos/seed/99/600/400',
    );

    bool succes;
    if (estEdition) {
      succes = await provider.modifierPost(widget.postExistant!.id!, post);
    } else {
      succes = await provider.creerPost(post);
    }

    setState(() => _enCours = false);
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(succes
            ? (estEdition ? 'Article modifié avec succès !' : 'Article publié avec succès !')
            : 'Une erreur est survenue. Veuillez réessayer.'),
        backgroundColor: succes ? const Color(0xFF1A3A1A) : const Color(0xFF3A1A1A),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );

    if (succes) {
      if (estEdition) {
        context.go('/detail/${widget.postExistant!.id}');
      } else {
        context.go('/');
      }
    }
  }
}
