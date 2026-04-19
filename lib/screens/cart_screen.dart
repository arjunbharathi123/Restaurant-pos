import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/providers.dart';
import '../theme.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('My Cart')),
      body: cart.items.isEmpty
          ? Center(child: Text('Your cart is empty', style: GoogleFonts.poppins(fontSize: 18)))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cart.items.length,
              itemBuilder: (context, index) {
                final item = cart.items[index];
                return Dismissible(
                  key: Key('${item.item.id}_$index'),
                  onDismissed: (_) => cart.removeFromCart(index),
                  background: Container(color: Colors.red, alignment: Alignment.centerRight, padding: EdgeInsets.only(right: 20), child: Icon(Icons.delete, color: Colors.white)),
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: ListTile(
                      title: Text(item.item.name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                      subtitle: Text('${item.selectedSize} | Addons: ${item.selectedAddons.join(', ')}'),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('x${item.quantity}', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                          Text('\$${item.totalPrice.toStringAsFixed(2)}', style: GoogleFonts.poppins(color: AppColors.primary)),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: cart.items.isEmpty 
        ? null 
        : Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total Amount', style: GoogleFonts.poppins(fontSize: 18)),
                    Text('\$${cart.totalAmount.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    onPressed: () async {
                      await cart.sendToKitchen();
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Order sent to Kitchen Successfully!'), backgroundColor: AppColors.success));
                      Navigator.pop(context);
                    },
                    child: Text('SAVE TO KITCHEN', style: GoogleFonts.poppins(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
