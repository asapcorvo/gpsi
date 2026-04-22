import 'package:flutter/material.dart';
import 'package:getwidget/getwidget.dart';
import 'package:psi/lista_locais_dinamicos_ecra.dart';
import 'package:psi/lista_locais_ecra.dart';
import 'package:psi/pag2.dart';

class SegundoEcra extends StatelessWidget {
  const SegundoEcra({super.key});

  // Ecra secundario com botao para voltar.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Sintaxes',
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white), // seta branca
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
          //  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(height: MediaQuery.of(context).size.height*0.10  ),


              const Text(
                'Listas',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              // Botao para abrir exemplo de lista com a classe Locais.
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.300,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ListaLocaisEcra(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.list),
                  label: const Text('exemplo de listas com classe'),
                ),
              ),
              const SizedBox(height: 12),

              // Botao para abrir lista com pontuacao dinamica.
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.300,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ListaLocaisDinamicosEcra(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.tune),
                  label: const Text('Exemplo de valores dinamicos'),
                ),
              ),


              SizedBox(height: MediaQuery.of(context).size.height*0.05  ),

              // Botao para avancar para o terceiro ecra.
              const Text(
                'Navegação',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.200,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TerceiroEcra(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Ir para terceiro ecra'),
                ),
              ),
              const SizedBox(height: 100),


                // botao fechar ecra, volta para o ecra anterior
              GFIconButton(
                onPressed: (){
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 25
                ),

                color: Colors.orange,
                buttonBoxShadow: true,

              ),

            ],
          ),
        ),
      ),
    );
  }
}
