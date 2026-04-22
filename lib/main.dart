import 'package:flutter/material.dart';

import 'package:getwidget/getwidget.dart';
import 'package:psi/pag1.dart';



// Ponto de entrada da aplicacao.
void main() {
  runApp(const EshmApp());
}

class EshmApp extends StatelessWidget {
  const EshmApp({super.key});

  // Configuracao global da aplicacao.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ESHM',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Ecra principal com imagem, titulo e botoes de navegacao.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aulas de PSI'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 12),

              // Titulo principal.
              const Text(
                'ESHM',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              // Subtitulo com o nome da escola.
              const Text(
                'Escola Secundaria Henrique Medina',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),

              // Imagem dentro de um container centralizado.
              Expanded(
                child: Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width*0.400,
                    height: MediaQuery.of(context).size.height*0.500,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 12,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        'assets/Artboard1.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),



// Exemplo de botao package
              GFButton(
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const SegundoEcra(),),);

                },
                text: "Exemplos de funcionalidades",
                icon: const Icon(Icons.code, color: Colors.white,),
                type: GFButtonType.solid,
                color: Colors.black,
                textColor: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
