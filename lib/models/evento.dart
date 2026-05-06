// classe que representa um evento
class Evento {
  final int id;
  final String titulo;
  final DateTime data;
  final String local;
  final String descricao;
  final String imagemUrl;
  bool favorito;

  // construtor padrão
  Evento({
    required this.id,
    required this.titulo,
    required this.data,
    required this.local,
    required this.descricao,
    required this.imagemUrl,
    this.favorito = false,
  });

  // construtor que cria uma cópia de outro evento
  Evento.copiarDe(Evento e)
      : id = e.id,
        titulo = e.titulo,
        data = e.data,
        local = e.local,
        descricao = e.descricao,
        imagemUrl = e.imagemUrl,
        favorito = e.favorito;
}
