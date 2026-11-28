import 'package:material_ui/material_ui.dart';

import '../models/tasa_cambio.dart';
import '../services/moneda_service.dart';

class ConversorScreen extends StatefulWidget {
  final double totalGastos;

  const ConversorScreen({super.key, required this.totalGastos});

  @override
  State<ConversorScreen> createState() => _ConversorScreenState();
}

class _ConversorScreenState extends State<ConversorScreen> {
  final MonedaService _servicio = MonedaService();
  final _cantidadController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  TasaCambio? _tasas;

  bool _cargando = true;
  bool _error = false;

  String _moneda = 'USD';
  double? _resultado;

  final Map<String, String> _monedas = {
    'USD': 'Dólar estadounidense',
    'EUR': 'Euro',
    'MXN': 'Peso mexicano',
    'BRL': 'Real brasileño',
  };

  @override
  void initState() {
    super.initState();
    _cantidadController.text = widget.totalGastos.toStringAsFixed(2);
    _cargarTasas();
  }

  Future<void> _cargarTasas() async {
    setState(() {
      _cargando = true;
      _error = false;
      _resultado = null;
    });

    try {
      final tasas = await _servicio.obtenerTasas();

      if (!mounted) return;

      setState(() {
        _tasas = tasas;
        _cargando = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = true;
        _cargando = false;
      });
    }
  }

  void _convertir() {
    if (!_formKey.currentState!.validate()) return;

    final cantidad = double.parse(_cantidadController.text);

    final tasa = _tasas?.tasas[_moneda];

    if (tasa == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tasa de cambio no disponible')),
      );
      return;
    }

    setState(() {
      _resultado = cantidad * tasa;
    });
  }

  @override
  void dispose() {
    _cantidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversor de monedas'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: _cargando ? null : _cargarTasas,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _error
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.wifi_off, size: 60, color: Colors.red),
                  const SizedBox(height: 15),
                  const Text('No se pudieron cargar las tasas'),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: _cargarTasas,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reintentar'),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Convierte tus pesos colombianos',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 25),

                    TextFormField(
                      controller: _cantidadController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Cantidad en COP',
                        prefixIcon: Icon(Icons.attach_money),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (_) {
                        setState(() {
                          _resultado = null;
                        });
                      },
                      validator: (value) {
                        final numero = double.tryParse(value ?? '');

                        if (numero == null || !numero.isFinite || numero <= 0) {
                          return 'Ingresa una cantidad válida';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    DropdownButtonFormField<String>(
                      initialValue: _moneda,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Moneda de destino',
                        border: OutlineInputBorder(),
                      ),
                      items: _monedas.entries.map((moneda) {
                        return DropdownMenuItem(
                          value: moneda.key,
                          child: Text('${moneda.key} - ${moneda.value}'),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            _moneda = value;
                            _resultado = null;
                          });
                        }
                      },
                    ),

                    const SizedBox(height: 25),

                    ElevatedButton.icon(
                      onPressed: _convertir,
                      icon: const Icon(Icons.currency_exchange),
                      label: const Text('Convertir'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(16),
                      ),
                    ),

                    const SizedBox(height: 25),

                    if (_resultado != null)
                      Card(
                        color: Colors.green.shade100,
                        child: Padding(
                          padding: const EdgeInsets.all(25),
                          child: Column(
                            children: [
                              const Text('Resultado'),
                              const SizedBox(height: 10),
                              Text(
                                '${_resultado!.toStringAsFixed(2)} $_moneda',
                                style: const TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    const SizedBox(height: 20),

                    const Text(
                      'Tasas proporcionadas por ExchangeRate-API',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
