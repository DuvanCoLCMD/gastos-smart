import 'package:material_ui/material_ui.dart';

import 'models/gasto.dart';
import 'screens/registrar_gasto.dart';
import 'screens/historial.dart';
import 'screens/conversor.dart';
import 'services/gasto_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GastosSmart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const InicioScreen(),
    );
  }
}

class InicioScreen extends StatefulWidget {
  const InicioScreen({super.key});

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {
  final List<Gasto> _gastos = [];
  final GastoService _gastoService = GastoService();

  bool _cargando = true;
  bool _guardando = false;
  bool _errorCarga = false;

  @override
  void initState() {
    super.initState();
    _cargarGastos();
  }

  Future<void> _cargarGastos() async {
    setState(() {
      _cargando = true;
      _errorCarga = false;
    });

    try {
      final gastos = await _gastoService.cargarGastos();

      if (!mounted) return;

      setState(() {
        _gastos.clear();
        _gastos.addAll(gastos);
        _cargando = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _cargando = false;
        _errorCarga = true;
      });
    }
  }

  Future<bool> _eliminarGasto(Gasto gasto) async {
    if (_guardando) return false;

    setState(() {
      _guardando = true;
    });

    try {
      final gastosActualizados = List<Gasto>.from(_gastos);
      gastosActualizados.remove(gasto);

      await _gastoService.guardarGastos(gastosActualizados);

      if (!mounted) return false;

      setState(() {
        _gastos.remove(gasto);
      });

      return true;
    } catch (e) {
      return false;
    } finally {
      if (mounted) {
        setState(() {
          _guardando = false;
        });
      }
    }
  }

  double get totalGastos {
    return _gastos.fold(0.0, (total, gasto) => total + gasto.valor);
  }

  Future<void> _registrarGasto() async {
    final nuevoGasto = await Navigator.push<Gasto>(
      context,
      MaterialPageRoute(builder: (context) => const RegistrarGastoScreen()),
    );

    if (!mounted || nuevoGasto == null) return;

    setState(() {
      _guardando = true;
    });

    try {
      final gastosActualizados = [..._gastos, nuevoGasto];

      await _gastoService.guardarGastos(gastosActualizados);

      if (!mounted) return;

      setState(() {
        _gastos.add(nuevoGasto);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gasto guardado correctamente')),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error al guardar el gasto')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _guardando = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GastosSmart'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _errorCarga
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Error al cargar los gastos'),
                  ElevatedButton(
                    onPressed: _cargarGastos,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Bienvenido a GastosSmart',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  const Text('Organiza y controla tus gastos personales.'),

                  const SizedBox(height: 25),

                  Card(
                    color: Colors.green.shade100,
                    child: Padding(
                      padding: const EdgeInsets.all(25),
                      child: Column(
                        children: [
                          const Text(
                            'Total de gastos',
                            style: TextStyle(fontSize: 18),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            '\$${totalGastos.toStringAsFixed(0)} COP',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text('${_gastos.length} gastos registrados'),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  ElevatedButton.icon(
                    onPressed: _guardando ? null : _registrarGasto,
                    icon: const Icon(Icons.add),
                    label: Text(
                      _guardando ? 'Guardando...' : 'Registrar gasto',
                    ),
                  ),

                  const SizedBox(height: 10),

                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HistorialScreen(
                            gastos: _gastos,
                            onEliminar: _eliminarGasto,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.history),
                    label: const Text('Ver historial'),
                  ),

                  const SizedBox(height: 10),

                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ConversorScreen(totalGastos: totalGastos),
                        ),
                      );
                    },
                    icon: const Icon(Icons.currency_exchange),
                    label: const Text('Conversor de monedas'),
                  ),
                ],
              ),
            ),
    );
  }
}
