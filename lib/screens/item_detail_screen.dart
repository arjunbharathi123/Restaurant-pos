import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import '../theme.dart';

class ItemDetailScreen extends StatefulWidget {
  final MenuItem item;
  ItemDetailScreen({required this.item});

  @override
  _ItemDetailScreenState createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  int quantity = 1;
  String selectedSize = 'Medium';
  List<String> selectedAddons = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text(widget.item.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(24)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(
                    widget.item.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Icon(Icons.fastfood, size: 100, color: Colors.grey[300]),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text(widget.item.name, style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold)),
            Text('\$${widget.item.price.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 22, color: AppColors.primary, fontWeight: FontWeight.w600)),
            const SizedBox(height: 32),
            
            Text('Select Size', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: widget.item.sizes.map((size) {
                final isSelected = selectedSize == size;
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: ChoiceChip(
                    label: Text(size),
                    selected: isSelected,
                    onSelected: (val) => setState(() => selectedSize = size),
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
                  ),
                );
              }).toList(),
            ),
            
            const SizedBox(height: 32),
            Text('Add-ons (Optional)', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: widget.item.addons.map((addon) {
                final isSelected = selectedAddons.contains(addon);
                return FilterChip(
                  label: Text(addon),
                  selected: isSelected,
                  onSelected: (val) {
                    setState(() {
                      if (val) selectedAddons.add(addon);
                      else selectedAddons.remove(addon);
                    });
                  },
                );
              }).toList(),
            ),
            
            const SizedBox(height: 32),
            Text('Quantity', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.remove_circle_outline, size: 32),
                  onPressed: () => setState(() => quantity = quantity > 1 ? quantity - 1 : 1),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text('$quantity', style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
                ),
                IconButton(
                  icon: Icon(Icons.add_circle_outline, size: 32, color: AppColors.primary),
                  onPressed: () => setState(() => quantity++),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(24),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            minimumSize: Size(double.infinity, 56),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          onPressed: () {
            final cartItem = CartItem(
              item: widget.item,
              quantity: quantity,
              selectedSize: selectedSize,
              selectedAddons: selectedAddons,
            );
            Provider.of<CartProvider>(context, listen: false).addToCart(cartItem);
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added to Cart!')));
          },
          child: Text('Add to Cart', style: GoogleFonts.poppins(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
