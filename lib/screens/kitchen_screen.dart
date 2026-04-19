import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/models.dart';
import '../services/database_service.dart';
import '../theme.dart';

class KitchenScreen extends StatefulWidget {
  @override
  _KitchenScreenState createState() => _KitchenScreenState();
}

class _KitchenScreenState extends State<KitchenScreen> {
  List<KitchenOrder> orders = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    final data = await DatabaseService().getPendingOrders();
    setState(() {
      orders = data;
      isLoading = false;
    });
  }

  Future<void> _markPrepared(int id) async {
    await DatabaseService().markAsPrepared(id);
    _loadOrders();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Order Prepared!')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kitchen Dashboard', style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: Icon(Icons.refresh), onPressed: _loadOrders),
          IconButton(icon: Icon(Icons.logout), onPressed: () => Navigator.pop(context)),
        ],
      ),
      body: isLoading 
        ? Center(child: CircularProgressIndicator())
        : orders.isEmpty 
          ? Center(child: Text('No pending orders', style: GoogleFonts.poppins(fontSize: 18)))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                final List items = jsonDecode(order.itemsJson);

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Order #${order.id}', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
                            Chip(label: Text(order.status), backgroundColor: Colors.orange[100]),
                          ],
                        ),
                        const Divider(),
                        ...items.map((item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Text('${item['qty']}x ${item['name']} (${item['size']})', style: GoogleFonts.poppins(fontSize: 16)),
                        )).toList(),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: AppColors.success),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: () => _markPrepared(order.id!),
                            child: Text('Mark as Prepared', style: GoogleFonts.poppins(color: AppColors.success, fontWeight: FontWeight.bold)),
                          ),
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
