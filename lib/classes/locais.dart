class Locais {
  // Os campos sao final para que o objeto nao mude depois de criado.
  // Isto torna os dados mais seguros e permite usar construtor const.
  final String imagem;
  final String nome;
  final double pontuacao;

  const Locais({
    required this.imagem, // required implica obrigatorio, significa que é um parametro obrigatorio a ser inserido.
    required this.nome,
    required this.pontuacao,
  });
}
