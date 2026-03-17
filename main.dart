import 'package:flutter/material.dart';

void main() {
  runApp(const CardapioApp());
}

class CardapioApp extends StatelessWidget {
  const CardapioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cardápio do Cedup',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA), 
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
      ),
      home: const TelaPrincipal(),
    );
  }
}

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  int _diaSelecionado = 0;

  final List<String> diasDaSemana = [
    'Segunda',
    'Terça',
    'Quarta',
    'Quinta',
    'Sexta'
  ];

  final List<String> turnos = ['Café da Manhã', 'Almoço', 'Café da Tarde', 'Janta'];
  
  final Map<String, Map<String, String>> dadosDoCardapio = {
    'Segunda': {
      'Café da Manhã': 'Salada de Frutas, Iorgute de mel e biscoito caseiro.',
      'Almoço': 'Omelete de cenoura, Arroz, Feijão,Salada de acelga.',
      'Café da Tarde': 'Risoto de frango e Salada.',
      'Janta': 'Carne bovina em iscas acebolada, Arroz, Feijão, Abóbora refogada.',
    },
    'Terça': {
      'Café da Manhã': 'Polenta de Molho de frango,Aarroz, Feijão, Salada de pepino.',
      'Almoço': 'Carne bovina, Arroz, Feijão, Salada de repolho',
      'Café da Tarde': 'Cuca de uva, Suco de uva.',
      'Janta': 'Polenta de Molho de frango,Aarroz, Feijão, Salada de pepino.',
    },
    'Quarta': {
      'Café da Manhã': 'Sanduíche de queijo, Suco de uva.',
      'Almoço': 'Filé de tilapia refogado, Arroz, Feijão, Salada de alface.',
      'Café da Tarde': 'Carne bovína em Cubos refogada com tomate, Arroz, Feijão, Purê de batata.',
      'Janta': 'Carne bovína Moida refogada com tomate, Arroz, Feijão, Purê de batata.',
    },
    'Quinta': {
      'Café da Manhã': 'Omelete de Espinafre com Queijo, Salada de tomate.',
      'Almoço': 'Frango assado, Arroz, Feijão, Batata refogada.',
      'Café da Tarde': 'Iorgute natural, Biscoito caseiro sem gordura trans.',
      'Janta': 'Omelete de Espinafre com Queijo, Salada de tomate.',
    },
    'Sexta': {
      'Café da Manhã': 'Filé de tilapia refogado, Arroz, Feijão, Salada de alface.',
      'Almoço': 'Carne bovína Moida refogada com tomate, Arroz, Feijão, Purê de batata.',
      'Café da Tarde': 'Pão massinha com omelete de cenoura ralada, Suco de uva.',
      'Janta': 'Filé de tilapia refogado, Arroz, Feijão, Salada de alface.',
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cardápio do Cedup',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Row(
        children: [
          Container(
            width: 120,
            color: Colors.white,
            child: ListView.builder(
              itemCount: diasDaSemana.length,
              itemBuilder: (context, index) {
                bool isSelected = _diaSelecionado == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _diaSelecionado = index;
                    });
                  },
                  child: Container(
                    color: isSelected ? Colors.blue.shade100 : Colors.transparent, 
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                    child: Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          size: 16,
                          color: isSelected ? Colors.blue : Colors.grey,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          diasDaSemana[index],
                          style: TextStyle(
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            color: isSelected ? Colors.blue.shade800 : Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cardápio de ${diasDaSemana[_diaSelecionado]}-Feira',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      itemCount: turnos.length,
                      itemBuilder: (context, index) {
                        // Descobre qual é o dia e o turno que o app está desenhando agora
                        String diaAtual = diasDaSemana[_diaSelecionado];
                        String turnoAtual = turnos[index];
                        
                        // Busca o texto no nosso "banco de dados" (se não achar, avisa que tá sem cardápio)
                        String textoDaComida = dadosDoCardapio[diaAtual]?[turnoAtual] ?? 'Cardápio não cadastrado para este turno.';
                        return Card(
                          elevation: 2,
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: Colors.blue,
                              child: Icon(Icons.restaurant, color: Colors.white),
                            ),
                            title: Text(
                              turnoAtual, // Manhã, Almoço...
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              textoDaComida, // Aqui entra o texto dinâmico!
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}