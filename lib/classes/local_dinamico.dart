// Criamos uma classe nova porque em "Locais" a pontuacao e final (imutavel).
// Aqui a pontuacao nao e final para poder mudar com botoes + e -.
class LocalDinamico {
  final String imagem;
  final String nome;
  double pontuacao;

  LocalDinamico({
    required this.imagem,
    required this.nome,
    required this.pontuacao,
  });
}
