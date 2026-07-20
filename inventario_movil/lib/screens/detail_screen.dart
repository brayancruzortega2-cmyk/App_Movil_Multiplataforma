import 'dart:io';
import 'package:flutter/material.dart';
import '../models/product.dart';
import 'edit_product_screen.dart';
import '../db/database_helper.dart';
import 'map_screen.dart';

class DetailScreen extends StatelessWidget {
  final Product product;

  const DetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final imageExists =
        product.imagePath.isNotEmpty && File(product.imagePath).existsSync();

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 224, 224, 226),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 226, 225, 225),
        title: Text(
          product.name,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ⭐ Imagen del producto
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: imageExists
                    ? Image.file(
                        File(product.imagePath),
                        height: 240,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        height: 240,
                        width: double.infinity,
                        color: const Color.fromARGB(255, 215, 214, 214),
                        child: const Icon(
                          Icons.image_not_supported,
                          size: 80,
                          color: Colors.black45,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 20),

            // ⭐ Tarjeta de información
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 216, 216, 216),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    product.description,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Icon(Icons.inventory_2, color: Colors.blueAccent),
                      const SizedBox(width: 10),
                      Text(
                        "Cantidad: ${product.quantity}",
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.redAccent),
                      const SizedBox(width: 10),
                      const Text(
                        "Ubicación registrada",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ⭐ Botones modernos
            Column(
              children: [
                // ⭐ Ver en mapa
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 187, 190, 197),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.map),
                    label: const Text(
                      "Ver en mapa",
                      style: TextStyle(fontSize: 18),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MapScreen(product: product),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 12),

                // ⭐ Editar producto
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:  const Color.fromARGB(255, 199, 200, 201),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.edit),
                    label: const Text(

                      "Editar producto",
                      style: TextStyle(fontSize: 18),
                    ),
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditProductScreen(product: product),
                        ),
                      );
                      Navigator.pop(context);
                    },
                  ),
                ),

                const SizedBox(height: 12),

                // ⭐ Eliminar con confirmación + SnackBar
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 181, 184, 188),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.delete),
                    label: const Text(
                      "Eliminar producto",
                      style: TextStyle(fontSize: 18),
                      selectionColor: Colors.black,
                    ),
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (_) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          title: const Text(
                            "Confirmar eliminación",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          content: Text(
                            "¿Deseas eliminar el producto \"${product.name}\"?",
                            style: const TextStyle(fontSize: 16),
                          ),
                          actions: [
                            TextButton(
                              child: const Text(
                                "Cancelar",
                                style: TextStyle(color: Colors.grey),
                              ),
                              onPressed: () => Navigator.pop(context, false),
                            ),
                            TextButton(
                              child: const Text(
                                "Eliminar",
                                style: TextStyle(color: Colors.redAccent),
                              ),
                              onPressed: () => Navigator.pop(context, true),
                            ),
                          ],
                        ),
                      );

                      if (confirm == true) {
                        await DatabaseHelper.instance.deleteProduct(product.id!);

                        Navigator.pop(context);

                        // ⭐ SnackBar moderno
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Producto eliminado",
                              style: const TextStyle(fontSize: 16),
                            ),
                            backgroundColor: Colors.redAccent,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
