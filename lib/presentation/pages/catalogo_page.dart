import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/producto_viewmodel.dart';
import '../viewmodels/producto_state.dart';
import '../widgets/nav_drawer.dart';
import '../../domain/entities/producto.dart';

class CatalogoPage extends StatefulWidget {
  const CatalogoPage({super.key});

  @override
  State<CatalogoPage> createState() => _CatalogoPageState();
}

class _CatalogoPageState extends State<CatalogoPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<ProductoViewModel>().cargarProductos();
      }
    });
  }

  Widget _productoTile(Producto producto) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.indigo,
          child: Text(
            producto.nombre.isEmpty ? '?' : producto.nombre[0].toUpperCase(),
            style: const TextStyle(color: Colors.white),
          ),
        ),
        title: Text(
          producto.nombre,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${producto.categoria} • Código: ${producto.codigo}\n'
          'Stock: ${producto.stock}',
        ),
        isThreeLine: true,
        trailing: Text(
          'S/ ${producto.precio.toStringAsFixed(2)}',
          style: const TextStyle(
            color: Colors.indigo,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductoViewModel>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Productos'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Actualizar',
            onPressed: () => context.read<ProductoViewModel>().cargarProductos(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      drawer: const NavDrawer(),
      body: switch (vm.state.status) {
        ProductoStatus.loading =>
          const Center(child: CircularProgressIndicator()),
        ProductoStatus.error => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_off, size: 52, color: Colors.red),
                  const SizedBox(height: 12),
                  Text(vm.state.errorMessage, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () =>
                        context.read<ProductoViewModel>().cargarProductos(),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reintentar'),
                  ),
                ],
              ),
            ),
          ),
        ProductoStatus.success when vm.state.productos.isEmpty =>
          const Center(child: Text('No hay productos registrados.')),
        ProductoStatus.success => RefreshIndicator(
            onRefresh: () =>
                context.read<ProductoViewModel>().cargarProductos(),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: vm.state.productos.length,
              itemBuilder: (_, index) =>
                  _productoTile(vm.state.productos[index]),
            ),
          ),
        _ => Center(
            child: ElevatedButton.icon(
              onPressed: () =>
                  context.read<ProductoViewModel>().cargarProductos(),
              icon: const Icon(Icons.inventory_2_outlined),
              label: const Text('Cargar productos'),
            ),
          ),
      },
    );
  }
}
