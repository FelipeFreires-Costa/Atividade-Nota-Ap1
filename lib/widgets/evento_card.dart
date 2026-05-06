// imports
import 'package:flutter/material.dart';
import 'package:uni_eventos/models/evento.dart';
import 'package:intl/intl.dart';

// widget que mostra cada evento em um card
class EventoCard extends StatelessWidget {
  final Evento evento;
  final VoidCallback onTap;
  final VoidCallback onToggleFavorito;

  EventoCard({
    required this.evento,
    required this.onTap,
    required this.onToggleFavorito,
  });

  // constrói o card do evento
  @override
  Widget build(BuildContext context) {
    // formata a data
    final dateStr = DateFormat('dd/MM/yyyy – HH:mm').format(evento.data);
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        contentPadding: EdgeInsets.all(8),
        // imagem do evento
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.network(
            evento.imagemUrl,
            width: 80,
            height: 80,
            fit: BoxFit.cover,
            // se não carregar a imagem mostra um placeholder
            errorBuilder: (ctx, err, stack) => Container(
              width: 80,
              height: 80,
              color: Colors.orange[300],
              child: Icon(Icons.event, color: Colors.white),
            ),
          ),
        ),
        // nome do evento
        title: Text(evento.titulo),
        // data e local
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4),
            Text(dateStr),
            Text(evento.local),
          ],
        ),
        // botão de favoritar
        trailing: IconButton(
          icon: Icon(
            evento.favorito ? Icons.favorite : Icons.favorite_border,
            color: evento.favorito ? Colors.red : null,
          ),
          onPressed: onToggleFavorito,
        ),
      ),
    );
  }
}
