import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/state/shop_state.dart';
import '../../core/utils/formatters.dart';
import 'khata_card_screen.dart';
import 'promise_badge.dart';

class CustomerListScreen extends StatelessWidget {
  const CustomerListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: state.customers.length,
      itemBuilder: (context, index) {
        final c = state.customers[index];
        return Card(
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF1B5E20),
              child: Text(c.name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            subtitle: c.promisedBadge != null
                ? Padding(padding: const EdgeInsets.only(top: 6), child: PromiseBadge(label: c.promisedBadge!))
                : Text(c.phone),
            trailing: Text(
              Formatters.inr(c.pendingBalancePaise),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: c.pendingBalancePaise > 0 ? const Color(0xFFE65100) : Colors.green.shade700,
              ),
            ),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => KhataCardScreen(customerId: c.id)),
              );
            },
          ),
        );
      },
    );
  }
}
