import 'package:uni_eventos/models/evento.dart';

// classe que gera dados fake de eventos pra testar
class MockEvents {
  // lista de temas de palestras de SI
  static final List<String> temasSI = [
    'Segurança da Informação e Proteção de Dados',
    'Cloud Computing e Infraestrutura na Nuvem',
    'Big Data e Análise de Dados',
    'Inteligência Artificial e Machine Learning',
    'Banco de Dados e SQL Avançado',
    'Desenvolvimento Web Moderno',
    'DevOps e Integração Contínua',
    'Blockchain e Criptografia',
    'Internet das Coisas (IoT)',
    'Engenharia de Software e Metodologias Ágeis',
  ];

  // cria 50 eventos de exemplo
  static List<Evento> events = List.generate(50, (index) {
    final id = index + 1;
    // cada evento é um dia diferente
    final date = DateTime.now().add(Duration(days: index));
    // pega um tema da lista baseado no índice
    final tema = temasSI[(id - 1) % temasSI.length];
    return Evento(
      id: id,
      titulo: 'Palestra: $tema',
      data: date,
      local: 'Auditório ${((id - 1) % 5) + 1}',
      descricao:
          'Descrição do evento $id. Palestras, workshops e atividades práticas voltadas para estudantes. Participe!',
      imagemUrl:
          'https://picsum.photos/seed/uni_evento_$id/400/200',
    );
  });
}
