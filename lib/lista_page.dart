import 'package:flutter/material.dart';
import 'registro.dart';
import 'form_page.dart';

class ListaPage extends StatefulWidget {
  const ListaPage({super.key});

  @override
  State<ListaPage> createState() => _ListaPageState();
}

class _ListaPageState extends State<ListaPage> {
  // Lista em memória (sem persistência).
  final List<Registro> _registros = [
    Registro(campo1: 'Mesa', campo2: 'Madeira', campo3: 'Sala'),
  ];

  Future<void> _abrirForm({int? indice}) async {
    final resultado = await Navigator.push<Registro>(
      context,
      MaterialPageRoute(
        builder: (_) => FormPage(
          registro: indice == null ? null : _registros[indice],
        ),
      ),
    );
    if (resultado == null) return;
    setState(() {
      if (indice == null) {
        _registros.add(resultado);
      } else {
        _registros[indice] = resultado; // substitui, sem duplicar
      }
    });
  }

  void _excluir(int indice) {
    final r = _registros[indice];
    setState(() => _registros.removeAt(indice));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('"${r.campo1}" removido.')));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Loja de Móveis')),
        body: _registros.isEmpty
            ? const Center(child: Text('Nenhum registro cadastrado.'))
            : ListView.separated(
                itemCount: _registros.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final r = _registros[i];
                  return ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.chair)),
                    title: Text(r.campo1),
                    subtitle: Text('Material: ${r.campo2}  •  Ambiente: ${r.campo3}'),
                    onTap: () => _abrirForm(indice: i),
                    trailing: IconButton(
                      tooltip: 'Excluir',
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _excluir(i),
                    ),
                  );
                },
              ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _abrirForm(),
          icon: const Icon(Icons.add),
          label: const Text('Novo'),
        ),
      );
}
