// imports
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:uni_eventos/models/evento.dart';

// tela de inscrição no evento
class TelaInscricao extends StatefulWidget {
  final Evento evento;
  TelaInscricao({required this.evento});

  @override
  _TelaInscricaoState createState() => _TelaInscricaoState();
}

// estado da tela de inscrição
class _TelaInscricaoState extends State<TelaInscricao> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomeController;
  late TextEditingController _emailController;
  bool _subscribeUpdates = true;

  // inicializa os controllers
  @override
  void initState() {
    super.initState();
    _nomeController = TextEditingController();
    _emailController = TextEditingController();
  }

  // limpa os controllers quando sair da tela
  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  // valida e envia a inscrição
  void _submit() {
    // se o form for válido
    if (_formKey.currentState!.validate()) {
      final nome = _nomeController.text.trim();
      final email = _emailController.text.trim();
      // mostra mensagem avisando que inscrição foi feita
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Inscrição realizada: $nome ($email)')),
      );
      // volta pra tela anterior
      Navigator.of(context).pop();
    }
  }

  // constrói a interface do form
  @override
  Widget build(BuildContext context) {
    final isCupertino = Theme.of(context).platform == TargetPlatform.iOS;
    return Scaffold(
      appBar: AppBar(
        title: Text('Inscrição - ${widget.evento.titulo}'),
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // campo de nome
              TextFormField(
                controller: _nomeController,
                decoration: InputDecoration(labelText: 'Nome'),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Nome obrigatório';
                  }
                  return null;
                },
              ),
              // campo de email
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(labelText: 'E-mail'),
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'E-mail obrigatório';
                  }
                  if (!v.contains('@')) {
                    return 'E-mail inválido';
                  }
                  return null;
                },
              ),
              SizedBox(height: 12),
              // opção de receber atualizações
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Receber atualizações'),
                  Switch.adaptive(
                    value: _subscribeUpdates,
                    onChanged: (val) {
                      setState(() {
                        _subscribeUpdates = val;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 18),
              // botão de envio
              ElevatedButton(
                onPressed: _submit,
                child: Text('Enviar inscrição'),
              ),
              if (isCupertino) SizedBox(height: 8),
              if (isCupertino)
                Text(
                  'Rodando em iOS — componentes adaptativos usados',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
