import 'package:flutter/material.dart';

class Producto {
  final String nombre;
  final String descripcion;
  final String precio;
  final String categoria;
  final String imagen;

  const Producto({
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.categoria,
    required this.imagen,
  });
}

class ProductosScreen extends StatelessWidget {
  const ProductosScreen({Key? key}) : super(key: key);

  final List<Producto> listaProductos = const [
    Producto(
      nombre: 'Pancerotti Mixto',
      descripcion: 'Relleno de jamón, queso fundido y pollo desmechado.',
      precio: '\$9.500',
      categoria: 'Pancerottis',
      imagen: 'assets/images/pancerottis.jpg',
    ),
    Producto(
      nombre: 'Pancerotti Hawaiano',
      descripcion: 'Deliciosa combinación de jamón, queso y piña.',
      precio: '\$9.000',
      categoria: 'Pancerottis',
      imagen: 'assets/images/pancerottis.jpg',
    ),
    Producto(
      nombre: 'Gelatina de Mosaico',
      descripcion: 'Cubitos de gelatina de sabores con crema de leche.',
      precio: '\$4.500',
      categoria: 'Postres',
      imagen: 'assets/images/gelatina.jpg',
    ),
    Producto(
      nombre: 'Jugo Natural de Fresa',
      descripcion: 'Fresa fresca preparada en agua o leche.',
      precio: '\$5.500',
      categoria: 'Bebidas',
      imagen: 'assets/images/jugosNaturales.jpg',
    ),
    Producto(
      nombre: 'Jugo Natural de Maracuyá',
      descripcion: 'Refrescante maracuyá natural con toque dulce.',
      precio: '\$5.500',
      categoria: 'Bebidas',
      imagen: 'assets/images/jugosNaturales.jpg',
    ),
    Producto(
      nombre: 'Gaseosa Helada',
      descripcion: 'Bebida gaseosa personal bien fría.',
      precio: '\$4.000',
      categoria: 'Bebidas',
      imagen: 'assets/images/gaseosa.jpg',
    ),
  ];

  void _mostrarDetalleModal(BuildContext context, Producto producto) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    producto.imagen,
                    height: 120,
                    width: 120,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                producto.nombre,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4E342E),
                ),
              ),
              const SizedBox(height: 8),
              Chip(
                label: Text(producto.categoria),
                backgroundColor: const Color(0xFFD7CCC8),
              ),
              const SizedBox(height: 10),
              Text(producto.descripcion, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 10),
              Text(
                'Precio: ${producto.precio}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3E2723),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6D4C41),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('¡Pedido agregado: ${producto.nombre}!'),
                        backgroundColor: const Color(0xFF4E342E),
                      ),
                    );
                  },
                  child: const Text('Agregar al Pedido'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuestros Productos', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF4E342E),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        itemCount: listaProductos.length,
        itemBuilder: (context, index) {
          final prod = listaProductos[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  prod.imagen,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(prod.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${prod.categoria} - ${prod.precio}'),
              trailing: const Icon(Icons.add_shopping_cart, color: Color(0xFF4E342E)),
              onTap: () => _mostrarDetalleModal(context, prod),
            ),
          );
        },
      ),
    );
  }
}