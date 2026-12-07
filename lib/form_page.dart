import 'package:flutter/material.dart';
import 'registro.dart';

class FormPage extends StatefulWidget {
  final Registro? registro;
  const FormPage({super.key, this.registro});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _c1;
  late final TextEditingController _c2;
  late final TextEditingController _c3;

  bool get _editando => widget.registro != null;

  @override
  void initState() {
    super.initState();
    _c1 = TextEditingController(text: widget.registro?.campo1 ?? '');
    _c2 = TextEditingController(text: widget.registro?.campo2 ?? '');
    _c3 = TextEditingController(text: widget.registro?.campo3 ?? '');
  }

  @override
  void dispose() {
    _c1.dispose();
    _c2.dispose();
    _c3.dispose();
    super.dispose();
  }

  String? _validar(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Campo obrigatório' : null;

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      Registro(
        campo1: _c1.text.trim(),
        campo2: _c2.text.trim(),
        campo3: _c3.text.trim(),
      ),
    );
  }

  Widget _campo(TextEditingController c, String label) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: TextFormField(
          controller: c,
          decoration: InputDecoration(
              labelText: label, border: const OutlineInputBorder()),
          textCapitalization: TextCapitalization.sentences,
          validator: _validar,
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(_editando ? 'Editar registro' : 'Novo registro')),
        body: Form(
          key: _formKey,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            _campo(_c1, 'Móvel'),
            _campo(_c2, 'Material'),
            _campo(_c3, 'Ambiente'),
            FilledButton.icon(
              onPressed: _salvar,
              icon: const Icon(Icons.save),
              label: Text(_editando ? 'Salvar alterações' : 'Cadastrar'),
            ),
          ]),
        ),
      );
}
