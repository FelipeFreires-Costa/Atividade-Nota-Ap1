// imports necessários
import 'package:flutter/material.dart';
import 'package:uni_eventos/models/evento.dart';
import 'package:intl/intl.dart';
import 'tela_inscricao.dart';

// tela que mostra detalhes de um evento específico
class TelaDetalhes extends StatefulWidget {
  @override
  _TelaDetalhesState createState() => _TelaDetalhesState();
}

// estado da tela de detalhes
class _TelaDetalhesState extends State<TelaDetalhes> {
  late Evento evento;

  // quando dados da página mudarem
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // puxa os argumentos passados pela navegação
    final args = ModalRoute.of(context)!.settings.arguments;
    if (args is Evento) {
      evento = args;
    } else {
      // cria evento vazio se não encontrar
      evento = Evento(
        id: 0,
        titulo: 'Evento não encontrado',
        data: DateTime.now(),
        local: '-',
        descricao: '-',
        imagemUrl: '',
      );
    }
  }

  // constrói a interface
  @override
  Widget build(BuildContext context) {
    // formata a data do evento
    final dateStr = DateFormat('dd/MM/yyyy – HH:mm').format(evento.data);
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalhes'),
        // botão de favorito na barra
        actions: [
          IconButton(
            icon: Icon(
              evento.favorito ? Icons.favorite : Icons.favorite_border,
              color: evento.favorito ? Colors.red : null,
            ),
            onPressed: () {
              setState(() {
                evento.favorito = !evento.favorito;
              });
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // imagem do evento
            if (evento.imagemUrl.isNotEmpty)
              Image.network(
                evento.imagemUrl,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (ctx, err, stack) => Container(
                  height: 200,
                  color: Colors.orange[400],
                  child: Icon(Icons.event, size: 72, color: Colors.white),
                ),
              ),
            // informações do evento
            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // título em destaque
                  Text(evento.titulo,
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  // data e local
                  Row(
                    children: [
                      Icon(Icons.calendar_today, size: 16),
                      SizedBox(width: 6),
                      Text(dateStr),
                      SizedBox(width: 12),
                      Icon(Icons.place, size: 16),
                      SizedBox(width: 6),
                      Text(evento.local),
                    ],
                  ),
                  SizedBox(height: 12),
                  // descrição do evento
                  Text(evento.descricao),
                  SizedBox(height: 20),
                  // botão pra inscrever
                  ElevatedButton.icon(
                    icon: Icon(Icons.edit),
                    label: Text('Inscrever-se'),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (ctx) => TelaInscricao(evento: evento),
                          fullscreenDialog: true,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
