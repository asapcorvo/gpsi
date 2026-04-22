import 'package:flutter/material.dart';

import 'classes/locais.dart';








class ListaLocaisEcra extends StatelessWidget {
  const ListaLocaisEcra({super.key});

  /*
  'static' -> esta lista pertence à classe, nao a um objeto especifico.
 'const'  -> a lista e os seus valores nao podem ser alterados.
 'List<Locais>' -> e uma lista de objetos do tipo Locais.
 '_locais' -> o "_" no inicio torna a variavel privada neste ficheiro.

  Resumindo:

  static = da classe
  const = imutável
  _locais = privado
  List<Locais> = lista de locais



   */

  // Lista simples de exemplo usando a classe Locais.
  static const List<Locais> _locais = [


    Locais(
      imagem: 'assets/locais/12053.webp',
      nome: 'Local 1',
      pontuacao: 5.0,
    ),



    Locais(
      imagem: 'assets/locais/12274.webp',
      nome: 'Local 2',
      pontuacao: 4.2,
    ),
    Locais(
      imagem: 'assets/locais/14558.webp',
      nome: 'Local 3',
      pontuacao: 4.8,
    ),
    Locais(
      imagem: 'assets/locais/14958.webp',
      nome: 'Local 4',
      pontuacao: 4.1,
    ),
    Locais(imagem: 'assets/locais/14958.webp', nome: 'nome', pontuacao: 2.0),
    Locais(
      imagem: 'assets/locais/12053.webp',
      nome: 'Local 1',
      pontuacao: 5.0,
    ),
    Locais(
      imagem: 'assets/locais/12274.webp',
      nome: 'Local 2',
      pontuacao: 4.2,
    ),
    Locais(
      imagem: 'assets/locais/14558.webp',
      nome: 'Local 3',
      pontuacao: 4.8,
    ),
    Locais(
      imagem: 'assets/locais/14958.webp',
      nome: 'Local 4',
      pontuacao: 4.1,
    ),
    Locais(imagem: 'assets/locais/14958.webp', nome: 'nome', pontuacao: 2.0)

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exemplo de listas com classe'),
      ),
      body: ListView.builder(
        // definimos a orientação da lista
        scrollDirection: Axis.vertical,

        // Quantidade de itens que a lista vai mostrar.
        itemCount: _locais.length,
        // Funcao que constroi cada linha da lista.
        // "index" indica a posicao atual (0, 1, 2...).
        itemBuilder: (context, index) {
          // Pega o local correspondente a este index.
          final local = _locais[index];

          return

          SizedBox(
            height: MediaQuery.of(context).size.height*0.200,
            width:MediaQuery.of(context).size.width*0.300,
          child:
            Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  // Aqui podemos controlar o tamanho da imagem sem limite do ListTile.
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      local.imagem,
                      width: 110,
                      height: 110,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          local.nome,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Pontuação: ${local.pontuacao.toStringAsFixed(1)}',
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.star, color: Colors.orange, size: 30,)
                ],
              ),
            ),
          ),
          );
        },
      ),
    );
  }
}
