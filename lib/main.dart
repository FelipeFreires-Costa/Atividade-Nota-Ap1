// importando tudo que precisa do flutter
import 'package:flutter/material.dart';
import 'package:uni_eventos/data/mock_events.dart';
import 'package:uni_eventos/screens/tela_detalhes.dart';
import 'package:uni_eventos/screens/tela_principal.dart';
import 'package:uni_eventos/models/evento.dart';

// função que inicia o app
void main() {
  runApp(UniEventosApp());
}

// classe principal da aplicação
class UniEventosApp extends StatelessWidget {
  // constrói a interface do app
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniEventos',
      // aqui configura as cores e estilos do app
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.light,
        ),
        primaryColor: Colors.deepOrange,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
          elevation: 0,
        ),

        listTileTheme: ListTileThemeData(
          iconColor: Colors.deepOrange,
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/',
      // definindo as rotas da aplicação
      routes: {
        '/': (ctx) => TelaPrincipal(events: MockEvents.events),
        '/detalhes': (ctx) => TelaDetalhes(),
      },
    );
  }
}
