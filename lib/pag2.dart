import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:psi/pag1.dart';

class TerceiroEcra extends StatelessWidget {
  const TerceiroEcra({super.key});

  // Terceiro ecra com exemplo simples de interface por plataforma.
  Widget _widgetPlataformaSimples() {
    // Forma simples: 1 variavel com plataforma atual.
    final String plataforma = kIsWeb ? 'web' : Platform.operatingSystem;

    String nomePlataforma = 'Outra';
    Color corTexto = Colors.black87;
    Widget imagem = Image.asset('assets/Artboard1.jpg', fit: BoxFit.cover);

    // Cor do texto e formato da imagem por plataforma.
    if (plataforma == 'ios') {
      nomePlataforma = 'iOS';
      corTexto = Colors.blue;
      imagem = ClipOval(
        child: Image.asset('assets/Artboard1.jpg', fit: BoxFit.cover),
      );
    } else if (plataforma == 'android') {
      nomePlataforma = 'Android';
      corTexto = Colors.green;
      imagem = ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Image.asset('assets/Artboard1.jpg', fit: BoxFit.cover),
      );
    } else if (plataforma == 'web') {
      nomePlataforma = 'Web';
      corTexto = Colors.deepOrange;
      imagem = Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.deepOrange, width: 2),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Image.asset('assets/Artboard1.jpg', fit: BoxFit.contain),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            'Plataforma: $nomePlataforma',
            style: TextStyle(
              color: corTexto,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Mesmo widget, visual diferente por dispositivo.',
            style: TextStyle(color: corTexto),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: 170,
            height: 170,
            child: imagem,
          ),
        ],
      ),
    );
  }
///
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terceiro ecra'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Text(
                  'Exemplo simples por plataforma',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),

                // Widget simples: muda cor de texto e formato da imagem.
                _widgetPlataformaSimples(),
                const SizedBox(height: 24),

                const Text(
                  'Correto para voltar: Navigator.pop(context).',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),

                // Correto: remove este ecra da pilha.
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Voltar CORRETO (pop)'),
                ),
                const SizedBox(height: 10),

                // Errado: empilha outro segundo ecra.
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SegundoEcra(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade700,
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.warning_amber_rounded),
                  label: const Text('Voltar ERRADO (push segundo)'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
