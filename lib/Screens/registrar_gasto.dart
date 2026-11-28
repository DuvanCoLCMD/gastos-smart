import 'package:material_ui/material_ui.dart';

import '../models/gasto.dart';

class RegistrarGastoScreen extends StatefulWidget {
  const RegistrarGastoScreen({super.key});

  @override
  State<RegistrarGastoScreen> createState() => _RegistrarGastoScreenState();
}

class _RegistrarGastoScreenState extends State<RegistrarGastoScreen> {
  final _formKey = GlobalKey<FormState>();

  final _descripcionController = TextEditingController();
  final _valorController = TextEditingController();

  String _categoria = 'Alimentación';

  final List<String> _categorias = [
    'Alimentación',
    'Transporte',
    'Compras',
    'Estudio',
    'Entretenimiento',
    'Otros',
  ];

  void _guardarGasto() {
    if (_formKey.currentState!.validate()) {
      final gasto = Gasto(
        descripcion: _descripcionController.text.trim(),
        valor: double.parse(_valorController.text),
        categoria: _categoria,
        fecha: DateTime.now(),
      );

      Navigator.pop(context, gasto);
    }
  }

  @override
  void dispose() {
    _descripcionController.dispose();
    _valorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar gasto'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Nuevo gasto',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 25),

              TextFormField(
                controller: _descripcionController,
                decoration: const InputDecoration(
                  labelText: 'Descripción',
                  hintText: 'Ejemplo: Almuerzo',
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingresa una descripción';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: _valorController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Valor en pesos colombianos',
                  prefixIcon: Icon(Icons.attach_money),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final numero = double.tryParse(value ?? '');

                  if (numero == null || !numero.isFinite || numero <= 0) {
                    return 'Ingresa un valor válido';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                initialValue: _categoria,
                decoration: const InputDecoration(
                  labelText: 'Categoría',
                  prefixIcon: Icon(Icons.category),
                  border: OutlineInputBorder(),
                ),
                items: _categorias.map((categoria) {
                  return DropdownMenuItem(
                    value: categoria,
                    child: Text(categoria),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _categoria = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: _guardarGasto,
                icon: const Icon(Icons.save),
                label: const Text('Guardar gasto'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
