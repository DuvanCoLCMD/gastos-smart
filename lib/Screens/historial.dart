import 'package:material_ui/material_ui.dart';

import '../models/gasto.dart';

class HistorialScreen extends StatefulWidget {
  final List<Gasto> gastos;
  final Future<bool> Function(Gasto) onEliminar;

  const HistorialScreen({
    super.key,
    required this.gastos,
    required this.onEliminar,
  });

  @override
  State<HistorialScreen> createState() => _HistorialScreenState();
}

class _HistorialScreenState extends State<HistorialScreen> {
  bool _eliminando = false;

  Future<void> _eliminarGasto(Gasto gasto) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar gasto'),
        content: Text('¿Deseas eliminar "${gasto.descripcion}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (!mounted || confirmar != true || _eliminando) {
      return;
    }

    setState(() {
      _eliminando = true;
    });

    final eliminado = await widget.onEliminar(gasto);

    if (!mounted) return;

    setState(() {
      _eliminando = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          eliminado
              ? 'Gasto eliminado correctamente'
              : 'Error al eliminar el gasto',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de gastos'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
      body: widget.gastos.isEmpty
          ? const Center(child: Text('No hay gastos registrados'))
          : ListView.builder(
              itemCount: widget.gastos.length,
              itemBuilder: (context, index) {
                final gasto = widget.gastos[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.shopping_cart),
                    ),
                    title: Text(gasto.descripcion),
                    subtitle: Text(
                      '${gasto.categoria}\n'
                      '${gasto.fecha.day}/${gasto.fecha.month}/${gasto.fecha.year}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '\$${gasto.valor.toStringAsFixed(0)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          onPressed: _eliminando
                              ? null
                              : () => _eliminarGasto(gasto),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
