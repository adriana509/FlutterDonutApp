import 'package:flutter/material.dart';
import 'package:flutter_application_6/models/product.dart';

class DetailPage extends StatefulWidget {
  final Product product;
  final void Function(int quantity) onAdd;
  const DetailPage({super.key, required this.product, required this.onAdd});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product.name)),
      body: Column(
        children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(widget.product.colorHex),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(
                child: Image.asset(widget.product.imageAsset, fit: BoxFit.contain),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => setState(() => qty = qty > 1 ? qty - 1 : 1),
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('$qty', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    IconButton(
                      onPressed: () => setState(() => qty += 1),
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
                Text("\$${widget.product.price.toStringAsFixed(0)}",
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF7A1C4),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () {
                    widget.onAdd(qty);
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.add_shopping_cart_outlined),
                  label: const Text('Añadir al carrito'),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}



