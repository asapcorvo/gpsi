import 'package:flutter/material.dart';
import 'package:psi/classes/local_dinamico.dart';

class ListaLocaisDinamicosEcra extends StatefulWidget {
  const ListaLocaisDinamicosEcra({super.key});

  @override
  State<ListaLocaisDinamicosEcra> createState() => _ListaLocaisDinamicosEcraState();
}

class _ListaLocaisDinamicosEcraState extends State<ListaLocaisDinamicosEcra> {
  // Esta lista e mutavel: a pontuacao pode mudar com setState.
  final List<LocalDinamico> _locais = [
    LocalDinamico(imagem: 'assets/locais/12053.webp', nome: 'Local 1', pontuacao: 4.0),
    LocalDinamico(imagem: 'assets/locais/12274.webp', nome: 'Local 2', pontuacao: 3.5),
    LocalDinamico(imagem: 'assets/locais/14558.webp', nome: 'Local 3', pontuacao: 4.2),
    LocalDinamico(imagem: 'assets/locais/14958.webp', nome: 'Local 4', pontuacao: 4.8),
  ];

  void _incrementarPontuacao(int index) {
    setState(() {
      _locais[index].pontuacao += 0.5;
    });
  }

  void _decrementarPontuacao(int index) {
    setState(() {
      if (_locais[index].pontuacao > 0) {
        _locais[index].pontuacao -= 0.5;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exemplo de valores dinamicos'),
      ),
      body: ListView.builder(
        itemCount: _locais.length,
        itemBuilder: (context, index) {
          final local = _locais[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      local.imagem,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          local.nome,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text('Pontuacao: ${local.pontuacao.toStringAsFixed(1)}'),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => _decrementarPontuacao(index),
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  IconButton(
                    onPressed: () => _incrementarPontuacao(index),
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
