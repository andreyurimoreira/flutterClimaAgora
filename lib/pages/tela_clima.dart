import 'package:flutter/material.dart';

import '../models/cidade_clima.dart';
import '../widgets/area_cidades.dart';

class TelaClima extends StatelessWidget {
  TelaClima({super.key});

  final List<CidadeClima> cidades = [
    CidadeClima(
      nome: "Belo Horizonte",
      temperatura: "28°C",
      condicao: "Ensolarado",
      icone: Icons.wb_sunny,
      imagem: "https://picsum.photos/300/200?1",
    ),
    CidadeClima(
      nome: "Curitiba",
      temperatura: "17°C",
      condicao: "Chuvoso",
      icone: Icons.cloud,
      imagem: "https://picsum.photos/300/200?2",
    ),
    CidadeClima(
      nome: "São Paulo",
      temperatura: "22°C",
      condicao: "Nublado",
      icone: Icons.cloud,
      imagem: "https://picsum.photos/300/200?3",
    ),
    CidadeClima(
      nome: "Rio de Janeiro",
      temperatura: "31°C",
      condicao: "Quente",
      icone: Icons.sunny,
      imagem: "https://picsum.photos/300/200?4",
    ),
    CidadeClima(
      nome: "Salvador",
      temperatura: "30°C",
      condicao: "Ensolarado",
      icone: Icons.wb_sunny,
      imagem: "https://picsum.photos/300/200?5",
    ),
    CidadeClima(
      nome: "Brasília",
      temperatura: "24°C",
      condicao: "Vento Forte",
      icone: Icons.air,
      imagem: "https://picsum.photos/300/200?6",
    ),
    CidadeClima(
      nome: "Manaus",
      temperatura: "29°C",
      condicao: "Tempestade",
      icone: Icons.thunderstorm,
      imagem: "https://picsum.photos/300/200?7",
    ),
    CidadeClima(
      nome: "Recife",
      temperatura: "27°C",
      condicao: "Nublado",
      icone: Icons.cloud,
      imagem: "https://picsum.photos/300/200?8",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final larguraTela = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text(""),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final largura = constraints.maxWidth;

          final celular = largura < 600;
          final tablet = largura >= 600 && largura < 900;
          final desktop = largura >= 900;

          final colunas = celular
              ? 1
              : tablet
                  ? 2
                  : 4;

          final cidadesExibidas =
              celular ? cidades.take(4).toList() : cidades;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: celular ? 16 / 9 : 16 / 5,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 4, 92, 26),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(
                      child: FittedBox(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              " Clima Agora",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Confira as condições do tempo em diversas cidades.",
                              style: TextStyle(
                                fontSize: 30,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),


                const SizedBox(height: 20),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: const [
                    Chip(label: Text("Ensolarado")),
                    Chip(label: Text("Chuvoso")),
                    Chip(label: Text("Frio")),
                    Chip(label: Text("Quente")),
                    Chip(label: Text("Nublado")),
                    Chip(label: Text("Vento Forte")),
                    Chip(label: Text("Tempestade")),
                  ],
                ),

                const SizedBox(height: 20),

                if (celular)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        "⭐ Cidade em destaque: Belo Horizonte",
                      ),
                    ),
                  ),

                if (tablet)
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text(
                      "Ver previsão para 7 dias",
                    ),
                  ),

                const SizedBox(height: 20),

                if (desktop)
                  const Text(
                    "🌎 Dados climáticos atualizados em tempo real.",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                const SizedBox(height: 20),

                

                AreaCidades(
                  cidades: cidadesExibidas,
                  colunas: colunas,
                ),

                const SizedBox(height: 20),

                Text(
                  "Largura atual: ${larguraTela.toStringAsFixed(0)} px",
                ),
                Text(
                  celular
                      ? "Dispositivo: Celular"
                      : tablet
                          ? "Dispositivo: Tablet"
                          : "Dispositivo: Desktop",
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}