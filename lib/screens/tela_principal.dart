// imports necessários para a tela principal
import 'package:flutter/material.dart';
import 'package:uni_eventos/models/evento.dart';
import 'package:uni_eventos/widgets/evento_card.dart';

// tela que mostra a lista de eventos
class TelaPrincipal extends StatefulWidget {
  final List<Evento> events;
  TelaPrincipal({required this.events});

  @override
  _TelaPrincipalState createState() => _TelaPrincipalState();
}

// estado da tela principal
class _TelaPrincipalState extends State<TelaPrincipal> {
  // constrói a widget principal
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // barra no topo do app
      appBar: AppBar(
        title: Text('UniEventos'),
        centerTitle: true,
      ),
      // corpo da página com lista de eventos
      body: ListView.builder(
        itemCount: widget.events.length,
        itemBuilder: (ctx, idx) {
          // pega o evento da lista
          final evento = widget.events[idx];
          return EventoCard(
            evento: evento,
            // quando clica no card vai pra página de detalhes
            onTap: () {
              Navigator.pushNamed(
                context,
                '/detalhes',
                arguments: evento,
              ).then((_) {
                setState(() {});
              });
            },
            // quando clica no ícone de favorito
            onToggleFavorito: () {
              setState(() {
                evento.favorito = !evento.favorito;
              });
            },
          );
        },
      ),
    );
  }
}
